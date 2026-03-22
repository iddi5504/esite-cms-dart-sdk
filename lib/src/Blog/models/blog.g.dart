// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlogExpanded _$BlogExpandedFromJson(Map<String, dynamic> json) => BlogExpanded(
  id: (json['id'] as num).toInt(),
  slug: json['slug'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  categories: json['categories'] as String,
  image: json['image'] as String?,
  mediaCollection: json['mediaCollection'],
  vorder: (json['vorder'] as num).toInt(),
  publishedAt: json['publishedAt'] as String,
  enabled: json['enabled'] as bool,
  deleted: json['deleted'] as bool,
  author: json['author'] == null
      ? null
      : Author.fromJson(json['author'] as Map<String, dynamic>),
  categoriesList: (json['categoriesList'] as List<dynamic>)
      .map((e) => Category.fromJson(e as Map<String, dynamic>))
      .toList(),
  attributeList: (json['attributeList'] as List<dynamic>)
      .map((e) => Attribute.fromJson(e as Map<String, dynamic>))
      .toList(),
  attributeKeyValueList: json['attributeKeyValueList'] as Map<String, dynamic>,
  displayAsPlainText: json['displayAsPlainText'] as bool,
  authorId: (json['authorId'] as num?)?.toInt(),
);

Map<String, dynamic> _$BlogExpandedToJson(BlogExpanded instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'categories': instance.categories,
      'image': instance.image,
      'mediaCollection': instance.mediaCollection,
      'vorder': instance.vorder,
      'publishedAt': instance.publishedAt,
      'enabled': instance.enabled,
      'deleted': instance.deleted,
      'author': instance.author,
      'categoriesList': instance.categoriesList,
      'attributeList': instance.attributeList,
      'attributeKeyValueList': instance.attributeKeyValueList,
      'displayAsPlainText': instance.displayAsPlainText,
      'authorId': instance.authorId,
    };

Blog _$BlogFromJson(Map<String, dynamic> json) => Blog(
  id: (json['id'] as num).toInt(),
  slug: json['slug'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  categories: json['categories'] as String,
  image: json['image'] as String?,
  mediaCollection: json['mediaCollection'],
  vorder: (json['vorder'] as num).toInt(),
  publishedAt: json['publishedAt'] as String,
  enabled: json['enabled'] as bool,
  deleted: json['deleted'] as bool,
  categoriesList: (json['categoriesList'] as List<dynamic>)
      .map((e) => Category.fromJson(e as Map<String, dynamic>))
      .toList(),
  attributeList: (json['attributeList'] as List<dynamic>)
      .map((e) => Attribute.fromJson(e as Map<String, dynamic>))
      .toList(),
  attributeKeyValueList: json['attributeKeyValueList'] as Map<String, dynamic>,
  displayAsPlainText: json['displayAsPlainText'] as bool,
  authorId: (json['authorId'] as num?)?.toInt(),
);

Map<String, dynamic> _$BlogToJson(Blog instance) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'title': instance.title,
  'description': instance.description,
  'categories': instance.categories,
  'image': instance.image,
  'mediaCollection': instance.mediaCollection,
  'vorder': instance.vorder,
  'publishedAt': instance.publishedAt,
  'enabled': instance.enabled,
  'deleted': instance.deleted,
  'categoriesList': instance.categoriesList,
  'attributeList': instance.attributeList,
  'attributeKeyValueList': instance.attributeKeyValueList,
  'displayAsPlainText': instance.displayAsPlainText,
  'authorId': instance.authorId,
};
