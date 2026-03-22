// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'api_list_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiListResponse<T> {
  final int pageNumber;
  final int pageSize;
  final int total;
  final List<T> content;

  const ApiListResponse({
    required this.pageNumber,
    required this.pageSize,
    required this.total,
    required this.content,
  });

  factory ApiListResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiListResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiListResponseToJson(this, toJsonT);
}
