// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeBoardModel {

 String? get id; String? get category;@JsonKey(name: 'title_en') String? get titleEn;@JsonKey(name: 'title_bn') String? get titleBn;@JsonKey(name: 'body_en') String? get bodyEn;@JsonKey(name: 'body_bn') String? get bodyBn;@JsonKey(name: 'published_at') String? get publishedAt;@JsonKey(name: 'is_read') bool? get isRead;@JsonKey(name: 'attachment_url') String? get attachmentUrl;
/// Create a copy of NoticeBoardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardModelCopyWith<NoticeBoardModel> get copyWith => _$NoticeBoardModelCopyWithImpl<NoticeBoardModel>(this as NoticeBoardModel, _$identity);

  /// Serializes this NoticeBoardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.titleBn, _this.titleBn) || other.titleBn == _this.titleBn)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.bodyBn, _this.bodyBn) || other.bodyBn == _this.bodyBn)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.attachmentUrl, _this.attachmentUrl) || other.attachmentUrl == _this.attachmentUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeBoardModel;
  return Object.hash(runtimeType,_this.id,_this.category,_this.titleEn,_this.titleBn,_this.bodyEn,_this.bodyBn,_this.publishedAt,_this.isRead,_this.attachmentUrl);
}

@override
String toString() {
  final _this = this as NoticeBoardModel;
  return 'NoticeBoardModel(id: ${_this.id}, category: ${_this.category}, titleEn: ${_this.titleEn}, titleBn: ${_this.titleBn}, bodyEn: ${_this.bodyEn}, bodyBn: ${_this.bodyBn}, publishedAt: ${_this.publishedAt}, isRead: ${_this.isRead}, attachmentUrl: ${_this.attachmentUrl})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardModelCopyWith<$Res>  {
  factory $NoticeBoardModelCopyWith(NoticeBoardModel value, $Res Function(NoticeBoardModel) _then) = _$NoticeBoardModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? category,@JsonKey(name: 'title_en') String? titleEn,@JsonKey(name: 'title_bn') String? titleBn,@JsonKey(name: 'body_en') String? bodyEn,@JsonKey(name: 'body_bn') String? bodyBn,@JsonKey(name: 'published_at') String? publishedAt,@JsonKey(name: 'is_read') bool? isRead,@JsonKey(name: 'attachment_url') String? attachmentUrl
});




}
/// @nodoc
class _$NoticeBoardModelCopyWithImpl<$Res>
    implements $NoticeBoardModelCopyWith<$Res> {
  _$NoticeBoardModelCopyWithImpl(this._self, this._then);

  final NoticeBoardModel _self;
  final $Res Function(NoticeBoardModel) _then;

/// Create a copy of NoticeBoardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? category = freezed,Object? titleEn = freezed,Object? titleBn = freezed,Object? bodyEn = freezed,Object? bodyBn = freezed,Object? publishedAt = freezed,Object? isRead = freezed,Object? attachmentUrl = freezed,}) {
  return _then(NoticeBoardModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,titleBn: freezed == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String?,bodyEn: freezed == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String?,bodyBn: freezed == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,isRead: freezed == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeBoardModel].
extension NoticeBoardModelPatterns on NoticeBoardModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? category, @JsonKey(name: 'title_en')  String? titleEn, @JsonKey(name: 'title_bn')  String? titleBn, @JsonKey(name: 'body_en')  String? bodyEn, @JsonKey(name: 'body_bn')  String? bodyBn, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'is_read')  bool? isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardModel() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? category, @JsonKey(name: 'title_en')  String? titleEn, @JsonKey(name: 'title_bn')  String? titleBn, @JsonKey(name: 'body_en')  String? bodyEn, @JsonKey(name: 'body_bn')  String? bodyBn, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'is_read')  bool? isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardModel():
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? category, @JsonKey(name: 'title_en')  String? titleEn, @JsonKey(name: 'title_bn')  String? titleBn, @JsonKey(name: 'body_en')  String? bodyEn, @JsonKey(name: 'body_bn')  String? bodyBn, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'is_read')  bool? isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardModel() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeBoardModel implements NoticeBoardModel {
   _NoticeBoardModel({this.id, this.category, @JsonKey(name: 'title_en') this.titleEn, @JsonKey(name: 'title_bn') this.titleBn, @JsonKey(name: 'body_en') this.bodyEn, @JsonKey(name: 'body_bn') this.bodyBn, @JsonKey(name: 'published_at') this.publishedAt, @JsonKey(name: 'is_read') this.isRead, @JsonKey(name: 'attachment_url') this.attachmentUrl});
  factory _NoticeBoardModel.fromJson(Map<String, dynamic> json) => _$NoticeBoardModelFromJson(json);

@override final  String? id;
@override final  String? category;
@override@JsonKey(name: 'title_en') final  String? titleEn;
@override@JsonKey(name: 'title_bn') final  String? titleBn;
@override@JsonKey(name: 'body_en') final  String? bodyEn;
@override@JsonKey(name: 'body_bn') final  String? bodyBn;
@override@JsonKey(name: 'published_at') final  String? publishedAt;
@override@JsonKey(name: 'is_read') final  bool? isRead;
@override@JsonKey(name: 'attachment_url') final  String? attachmentUrl;

/// Create a copy of NoticeBoardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardModelCopyWith<_NoticeBoardModel> get copyWith => __$NoticeBoardModelCopyWithImpl<_NoticeBoardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeBoardModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardModel&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead,attachmentUrl);
}

@override
String toString() {
    return 'NoticeBoardModel(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardModelCopyWith<$Res> implements $NoticeBoardModelCopyWith<$Res> {
  factory _$NoticeBoardModelCopyWith(_NoticeBoardModel value, $Res Function(_NoticeBoardModel) _then) = __$NoticeBoardModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? category,@JsonKey(name: 'title_en') String? titleEn,@JsonKey(name: 'title_bn') String? titleBn,@JsonKey(name: 'body_en') String? bodyEn,@JsonKey(name: 'body_bn') String? bodyBn,@JsonKey(name: 'published_at') String? publishedAt,@JsonKey(name: 'is_read') bool? isRead,@JsonKey(name: 'attachment_url') String? attachmentUrl
});




}
/// @nodoc
class __$NoticeBoardModelCopyWithImpl<$Res>
    implements _$NoticeBoardModelCopyWith<$Res> {
  __$NoticeBoardModelCopyWithImpl(this._self, this._then);

  final _NoticeBoardModel _self;
  final $Res Function(_NoticeBoardModel) _then;

/// Create a copy of NoticeBoardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? category = freezed,Object? titleEn = freezed,Object? titleBn = freezed,Object? bodyEn = freezed,Object? bodyBn = freezed,Object? publishedAt = freezed,Object? isRead = freezed,Object? attachmentUrl = freezed,}) {
  return _then(_NoticeBoardModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,titleBn: freezed == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String?,bodyEn: freezed == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String?,bodyBn: freezed == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,isRead: freezed == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
