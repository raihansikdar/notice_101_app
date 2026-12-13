import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/domain/repository/notice_board_repository.dart';

class NoticeBoardUseCase {
  final NoticeBoardRepository noticeBoardRepository;

  NoticeBoardUseCase(this.noticeBoardRepository);

  Future<List<NoticeBoardEntity>> call({bool unreadOnly = false}) {
    return noticeBoardRepository.getAllNotices(unreadOnly: unreadOnly);
  }

  Future<NoticeBoardEntity> markAsRead(String id) {
    return noticeBoardRepository.markAsRead(id);
  }

  Future<NoticeBoardEntity> markAsUnread(String id) {
    return noticeBoardRepository.markAsUnread(id);
  }

  Future<int> markAllRead() {
    return noticeBoardRepository.markAllRead();
  }
}
