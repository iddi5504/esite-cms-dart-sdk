// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'api_query.g.dart';

enum SortOrder { asc, desc }

@JsonSerializable()
class ApiListQueryParams {
  final int? page;
  final int? limit;
  final String? sortBy;
  final String? title;
  final String? itemNumber;
  final SortOrder? sortOrder;
  final String? search;
  final String? name;
  final String? entityId;
  final String? entityType;
  final String? invoiceUuid;
  final String? fromDate;
  final String? startDate;
  final String? endDate;
  final int? offset;
  final String? userUuid;
  final String? toDate;
  final String? entity;
  final String? currencyUuid;
  final String? entityParentId;

  ApiListQueryParams({
    this.page,
    this.limit,
    this.sortBy,
    this.title,
    this.itemNumber,
    this.sortOrder,
    this.search,
    this.name,
    this.entityId,
    this.entityType,
    this.invoiceUuid,
    this.fromDate,
    this.startDate,
    this.endDate,
    this.offset,
    this.userUuid,
    this.toDate,
    this.entity,
    this.currencyUuid,
    this.entityParentId,
  });

  factory ApiListQueryParams.fromJson(Map<String, dynamic> json) =>
      _$ApiListQueryParamsFromJson(json);

  Map<String, dynamic> toJson() => _$ApiListQueryParamsToJson(this);
}
