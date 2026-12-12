// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeBoardModel _$NoticeBoardModelFromJson(Map<String, dynamic> json) =>
    _NoticeBoardModel(
      id: json['id'] as String?,
      category: json['category'] as String?,
      titleEn: json['titleEn'] as String?,
      titleBn: json['titleBn'] as String?,
      bodyEn: json['bodyEn'] as String?,
      bodyBn: json['bodyBn'] as String?,
      publishedAt: json['publishedAt'] as String?,
      isRead: json['isRead'] as bool?,
    );

Map<String, dynamic> _$NoticeBoardModelToJson(_NoticeBoardModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'titleEn': instance.titleEn,
      'titleBn': instance.titleBn,
      'bodyEn': instance.bodyEn,
      'bodyBn': instance.bodyBn,
      'publishedAt': instance.publishedAt,
      'isRead': instance.isRead,
    };
