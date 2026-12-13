import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';

import 'notice_board_model.dart';

extension NoticeBoardModelMapper on NoticeBoardModel {
  NoticeBoardEntity toEntity() {
    return NoticeBoardEntity(
      id: id,
      category: category,
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      attachmentUrl: attachmentUrl,
      isRead: isRead ?? false,
    );
  }
}
