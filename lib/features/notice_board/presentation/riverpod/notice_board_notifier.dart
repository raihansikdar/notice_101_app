import 'package:dio/dio.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source_impl.dart';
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
NoticeBoardRepository noticeBoardRepository(Ref ref) {
  return NoticeBoardRepositoryImpl(
    ref.watch(noticeBoardRemoteDataSourceProvider),
  );
}

@riverpod
NoticeBoardUseCase noticeBoardUseCase(Ref ref) {
  return NoticeBoardUseCase(ref.watch(noticeBoardRepositoryProvider));
}

@riverpod
class NoticeBoardNotifier extends _$NoticeBoardNotifier {
  @override
  Future<List<NoticeBoardEntity>> build() {
    return ref.watch(noticeBoardUseCaseProvider).call();
  }

  Future<void> getNoticeBoardData({bool unreadOnly = false}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(noticeBoardUseCaseProvider)
          .call(unreadOnly: unreadOnly),
    );
  }
}
