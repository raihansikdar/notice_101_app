import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';

abstract class NoticeBoardRepository {
  Future<List<NoticeBoardEntity>> getAllNotices({bool unreadOnly = false});

  Future<NoticeBoardEntity> markAsRead(String id);

  Future<NoticeBoardEntity> markAsUnread(String id);

  Future<int> markAllRead();
}
