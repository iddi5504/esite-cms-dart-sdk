// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'attribute.g.dart';

@JsonSerializable()
class Attribute {
  final int id;
  final String shortName;
  final String dataType;
  final String keyTitle;
  final String? keyValueTitle;
  final String? parsedValue;

  Attribute({
    required this.id,
    required this.shortName,
    required this.dataType,
    required this.keyTitle,
    this.keyValueTitle,
    this.parsedValue,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) =>
      _$AttributeFromJson(json);

  Map<String, dynamic> toJson() => _$AttributeToJson(this);
}
