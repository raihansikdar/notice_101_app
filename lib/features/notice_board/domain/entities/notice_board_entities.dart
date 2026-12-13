class NoticeBoardEntity {
  const NoticeBoardEntity({
    this.id,
    this.category,
    this.titleEn,
    this.titleBn,
    this.bodyEn,
    this.bodyBn,
    this.publishedAt,
    this.attachmentUrl,
    this.isRead = false,
  });

  final String? id;
  final String? category;
  final String? titleEn;
  final String? titleBn;
  final String? bodyEn;
  final String? bodyBn;
  final String? publishedAt;
  final String? attachmentUrl;
  final bool isRead;

  NoticeBoardEntity copyWith({bool? isRead}) {
    return NoticeBoardEntity(
      id: id,
      category: category,
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      attachmentUrl: attachmentUrl,
      isRead: isRead ?? this.isRead,
    );
  }
}
