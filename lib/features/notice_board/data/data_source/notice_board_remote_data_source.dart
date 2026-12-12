import '../model/notice_board_model.dart';

abstract  class NoticeBoardRemoteDataSource {
  Future<List<NoticeBoardModel>> getNotices({bool unreadOnly = false});

  Future<NoticeBoardModel> markAsRead(String id);

  Future<int> markAllRead();
}
