import 'package:dio/dio.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source_impl.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_local_data_source.dart';
import 'package:notice_101_app/features/notice_board/data/repository/notice_board_repository_impl.dart';
import 'package:notice_101_app/features/notice_board/data/service/notice_board_mock_api_interceptor.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/domain/repository/notice_board_repository.dart';
import 'package:notice_101_app/features/notice_board/domain/use_case/notice_board_use_case.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_board_notifier.g.dart';

@riverpod
Dio noticeBoardDio(Ref ref) {
  final dio = Dio()..interceptors.add(NoticeBoardMockApiInterceptor());
  ref.onDispose(dio.close);
  return dio;
}

@riverpod
NoticeBoardRemoteDataSource noticeBoardRemoteDataSource(Ref ref) {
  return NoticeBoardRemoteDataSourceImpl(ref.watch(noticeBoardDioProvider));
}

@riverpod
NoticeBoardLocalDataSource noticeBoardLocalDataSource(Ref ref) {
  return NoticeBoardLocalDataSourceImpl();
}

@riverpod
NoticeBoardRepository noticeBoardRepository(Ref ref) {
  return NoticeBoardRepositoryImpl(
    ref.watch(noticeBoardRemoteDataSourceProvider),
    ref.watch(noticeBoardLocalDataSourceProvider),
  );
}

@riverpod
NoticeBoardUseCase noticeBoardUseCase(Ref ref) {
  return NoticeBoardUseCase(ref.watch(noticeBoardRepositoryProvider));
}

@riverpod
class NoticeBoardNotifier extends _$NoticeBoardNotifier {
  final Set<String> _markingReadIds = {};
  bool _markingAllRead = false;

  @override
  Future<List<NoticeBoardEntity>> build() {
    return ref.watch(noticeBoardUseCaseProvider).call();
  }

  Future<void> getNoticeBoardData({bool unreadOnly = false}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(noticeBoardUseCaseProvider).call(unreadOnly: unreadOnly),
    );
  }

  Future<void> setEmptyStatePreview(bool enabled) async {
    NoticeBoardMockApiInterceptor.debugReturnEmptyNotices = enabled;
    await getNoticeBoardData();
  }

  Future<void> markAsRead(String id) async {
    await setReadStatus(id, true);
  }

  Future<void> setReadStatus(String id, bool isRead) async {
    final currentNotices = state.value;
    if (currentNotices == null || _markingAllRead || !_markingReadIds.add(id)) {
      return;
    }

    final noticeIndex = currentNotices.indexWhere((notice) => notice.id == id);
    if (noticeIndex == -1 || currentNotices[noticeIndex].isRead == isRead) {
      _markingReadIds.remove(id);
      return;
    }

    final previousIsRead = currentNotices[noticeIndex].isRead;
    state = AsyncData([
      for (final notice in currentNotices)
        if (notice.id == id) notice.copyWith(isRead: isRead) else notice,
    ]);

    try {
      final useCase = ref.read(noticeBoardUseCaseProvider);
      if (isRead) {
        await useCase.markAsRead(id);
      } else {
        await useCase.markAsUnread(id);
      }
    } catch (_) {
      final latestNotices = state.value ?? currentNotices;
      state = AsyncData([
        for (final notice in latestNotices)
          if (notice.id == id)
            notice.copyWith(isRead: previousIsRead)
          else
            notice,
      ]);
      rethrow;
    } finally {
      _markingReadIds.remove(id);
    }
  }

  Future<void> markAllRead() async {
    final currentNotices = state.value;
    if (currentNotices == null ||
        _markingAllRead ||
        _markingReadIds.isNotEmpty) {
      return;
    }

    _markingAllRead = true;
    state = AsyncData(
      currentNotices.map((notice) => notice.copyWith(isRead: true)).toList(),
    );

    try {
      await ref.read(noticeBoardUseCaseProvider).markAllRead();
    } catch (_) {
      state = AsyncData(currentNotices);
      rethrow;
    } finally {
      _markingAllRead = false;
    }
  }
}
