// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'author.g.dart';

@JsonSerializable()
class Author {
  final int id;
  final String name;
  final String bio;
  final String notes;
  final String tenant;
  final String photo;
  final String createdAt;

  Author({
    required this.id,
    required this.name,
    required this.bio,
    required this.notes,
    required this.tenant,
    required this.photo,
    required this.createdAt,
  });

  factory Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);

  Map<String, dynamic> toJson() => _$AuthorToJson(this);
}
