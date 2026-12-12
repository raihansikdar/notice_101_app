import 'package:flutter_riverpod/legacy.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/domain/use_case/notice_board_use_case.dart';

class NoticeBoardNotifier extends StateNotifier<AsyncValue<List<NoticeBoardEntity>>> {

  NoticeBoardNotifier(this._noticeBoardUseCase) : super(const AsyncLoading()) {
    getNoticeBoardData();
  }

  final NoticeBoardUseCase _noticeBoardUseCase;

  Future<void> getNoticeBoardData({bool unreadOnly = false}) async {
    try {
      final notices = await _noticeBoardUseCase(unreadOnly: unreadOnly);
      state = AsyncData(notices);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
