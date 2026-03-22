// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'category.g.dart';

@JsonSerializable()
class Category {
  final int id;
  final String title;
  final String? image;
  final int vorder;
  final String categoryType;
  final bool enabled;
  final bool deleted;

  Category({
    required this.id,
    required this.title,
    this.image,
    required this.vorder,
    required this.categoryType,
    required this.enabled,
    required this.deleted,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
