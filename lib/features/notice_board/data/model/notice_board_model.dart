// class NoticeBoardModel {
//   const NoticeBoardModel({
//     required this.id,
//     required this.category,
//     required this.titleEn,
//     required this.titleBn,
//     required this.bodyEn,
//     required this.bodyBn,
//     required this.publishedAt,
//     required this.isRead,
//   });
//
//   final String id;
//   final String category;
//   final String titleEn;
//   final String titleBn;
//   final String bodyEn;
//   final String bodyBn;
//   final String publishedAt;
//   final bool isRead;
//
//   factory NoticeBoardModel.fromJson(Map<String, dynamic> json) {
//     return NoticeBoardModel(
//       id: json['id'] as String,
//       category: json['category'] as String,
//       titleEn: json['title_en'] as String,
//       titleBn: json['title_bn'] as String,
//       bodyEn: json['body_en'] as String,
//       bodyBn: json['body_bn'] as String,
//       publishedAt: json['published_at'] as String,
//       isRead: json['is_read'] as bool,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'category': category,
//     'title_en': titleEn,
//     'title_bn': titleBn,
//     'body_en': bodyEn,
//     'body_bn': bodyBn,
//     'published_at': publishedAt,
//     'is_read': isRead,
//   };
//
//   NoticeBoardModel copyWith({bool? isRead}) => NoticeBoardModel(
//     id: id,
//     category: category,
//     titleEn: titleEn,
//     titleBn: titleBn,
//     bodyEn: bodyEn,
//     bodyBn: bodyBn,
//     publishedAt: publishedAt,
//     isRead: isRead ?? this.isRead,
//   );
// }
//
// class NoticeListResponse {
//   const NoticeListResponse({required this.serverTime, required this.notices});
//
//   final DateTime serverTime;
//   final List<NoticeBoardModel> notices;
// }



import 'package:freezed_annotation/freezed_annotation.dart';
part 'notice_board_model.freezed.dart';
part 'notice_board_model.g.dart';

@freezed
abstract class NoticeBoardModel with _$NoticeBoardModel {
  factory NoticeBoardModel(
      {
        String? id,
        String? category,
        @JsonKey(name: 'title_en')
        String? titleEn,
        @JsonKey(name: 'title_bn')
        String? titleBn,
        @JsonKey(name: 'body_en')
        String? bodyEn,
        @JsonKey(name: 'body_bn')
        String? bodyBn,
        @JsonKey(name: 'published_at')
        String? publishedAt,
        @JsonKey(name: 'is_read')
        bool? isRead,
      }) = _NoticeBoardModel;


  factory NoticeBoardModel.fromJson(Map<String,dynamic>json) => _$NoticeBoardModelFromJson(json);
}
