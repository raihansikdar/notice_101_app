import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_local_data_source.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';

import '../../domain/repository/notice_board_repository.dart';
import '../model/notice_board_model_mapper.dart';

class NoticeBoardRepositoryImpl implements NoticeBoardRepository {
  final NoticeBoardRemoteDataSource noticeBoardRemoteDataSource;
  final NoticeBoardLocalDataSource noticeBoardLocalDataSource;

  NoticeBoardRepositoryImpl(
    this.noticeBoardRemoteDataSource,
    this.noticeBoardLocalDataSource,
  );

  @override
  Future<List<NoticeBoardEntity>> getAllNotices({
    bool unreadOnly = false,
  }) async {
    final models = await noticeBoardRemoteDataSource.getAllNotices(
      unreadOnly: unreadOnly,
    );

    final savedReadStates = await noticeBoardLocalDataSource.getReadStates();
    final notices = models.map((model) {
      final entity = model.toEntity();
      final savedIsRead = savedReadStates[entity.id];
      return savedIsRead == null
          ? entity
          : entity.copyWith(isRead: savedIsRead);
    }).toList();

    return unreadOnly
        ? notices.where((notice) => !notice.isRead).toList()
        : notices;
  }

  @override
  Future<NoticeBoardEntity> markAsRead(String id) async {
    final model = await noticeBoardRemoteDataSource.markAsRead(id);
    await noticeBoardLocalDataSource.saveReadState(id, true);
    return model.toEntity();
  }

  @override
  Future<NoticeBoardEntity> markAsUnread(String id) async {
    final model = await noticeBoardRemoteDataSource.markAsUnread(id);
    await noticeBoardLocalDataSource.saveReadState(id, false);
    return model.toEntity();
  }

  @override
  Future<int> markAllRead() async {
    final notices = await noticeBoardRemoteDataSource.getAllNotices();
    final updatedCount = await noticeBoardRemoteDataSource.markAllRead();
    await noticeBoardLocalDataSource.saveReadStates({
      for (final notice in notices)
        if (notice.id != null) notice.id!: true,
    });
    return updatedCount;
  }
}
