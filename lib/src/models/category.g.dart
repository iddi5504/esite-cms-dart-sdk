// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  image: json['image'] as String?,
  vorder: (json['vorder'] as num).toInt(),
  categoryType: json['categoryType'] as String,
  enabled: json['enabled'] as bool,
  deleted: json['deleted'] as bool,
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'image': instance.image,
  'vorder': instance.vorder,
  'categoryType': instance.categoryType,
  'enabled': instance.enabled,
  'deleted': instance.deleted,
};
