import '../model/notice_board_model.dart';

abstract class NoticeBoardRemoteDataSource {
  Future<List<NoticeBoardModel>> getAllNotices({bool unreadOnly = false});

  Future<NoticeBoardModel> markAsRead(String id);

  Future<NoticeBoardModel> markAsUnread(String id);

  Future<int> markAllRead();
}
