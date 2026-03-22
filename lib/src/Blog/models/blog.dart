import 'package:dart_package_1/src/models/attribute.dart';
import 'package:dart_package_1/src/models/author.dart';
import 'package:dart_package_1/src/models/category.dart';
// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'blog.g.dart';

@JsonSerializable()
class BlogExpanded {
  final int id;
  final String slug;
  final String title;
  final String description;
  final String categories;
  final String? image;
  final dynamic mediaCollection;
  final int vorder;
  final String publishedAt;
  final bool enabled;
  final bool deleted;
  final Author? author;
  final List<Category> categoriesList;
  final List<Attribute> attributeList;
  final Map<String, dynamic> attributeKeyValueList;
  final bool displayAsPlainText;
  final int? authorId;

  BlogExpanded({
    required this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.categories,
    this.image,
    this.mediaCollection,
    required this.vorder,
    required this.publishedAt,
    required this.enabled,
    required this.deleted,
    required this.author,
    required this.categoriesList,
    required this.attributeList,
    required this.attributeKeyValueList,
    required this.displayAsPlainText,
    required this.authorId,
  });

  factory BlogExpanded.fromJson(Map<String, dynamic> json) =>
      _$BlogExpandedFromJson(json);

  Map<String, dynamic> toJson() => _$BlogExpandedToJson(this);
}


@JsonSerializable()
class Blog {
  final int id;
  final String slug;
  final String title;
  final String description;
  final String categories;
  final String? image;
  final dynamic mediaCollection;
  final int vorder;
  final String publishedAt;
  final bool enabled;
  final bool deleted;
  final List<Category> categoriesList;
  final List<Attribute> attributeList;
  final Map<String, dynamic> attributeKeyValueList;
  final bool displayAsPlainText;
  final int? authorId;

  Blog({
    required this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.categories,
    this.image,
    this.mediaCollection,
    required this.vorder,
    required this.publishedAt,
    required this.enabled,
    required this.deleted,
    required this.categoriesList,
    required this.attributeList,
    required this.attributeKeyValueList,
    required this.displayAsPlainText,
    required this.authorId,
  });

  factory Blog.fromJson(Map<String, dynamic> json) => _$BlogFromJson(json);

  Map<String, dynamic> toJson() => _$BlogToJson(this);
}