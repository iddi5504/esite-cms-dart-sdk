// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_query.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiListQueryParams _$ApiListQueryParamsFromJson(Map<String, dynamic> json) =>
    ApiListQueryParams(
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      sortBy: json['sortBy'] as String?,
      title: json['title'] as String?,
      itemNumber: json['itemNumber'] as String?,
      sortOrder: $enumDecodeNullable(_$SortOrderEnumMap, json['sortOrder']),
      search: json['search'] as String?,
      name: json['name'] as String?,
      entityId: json['entityId'] as String?,
      entityType: json['entityType'] as String?,
      invoiceUuid: json['invoiceUuid'] as String?,
      fromDate: json['fromDate'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      offset: (json['offset'] as num?)?.toInt(),
      userUuid: json['userUuid'] as String?,
      toDate: json['toDate'] as String?,
      entity: json['entity'] as String?,
      currencyUuid: json['currencyUuid'] as String?,
      entityParentId: json['entityParentId'] as String?,
    );

Map<String, dynamic> _$ApiListQueryParamsToJson(ApiListQueryParams instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'sortBy': instance.sortBy,
      'title': instance.title,
      'itemNumber': instance.itemNumber,
      'sortOrder': _$SortOrderEnumMap[instance.sortOrder],
      'search': instance.search,
      'name': instance.name,
      'entityId': instance.entityId,
      'entityType': instance.entityType,
      'invoiceUuid': instance.invoiceUuid,
      'fromDate': instance.fromDate,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'offset': instance.offset,
      'userUuid': instance.userUuid,
      'toDate': instance.toDate,
      'entity': instance.entity,
      'currencyUuid': instance.currencyUuid,
      'entityParentId': instance.entityParentId,
    };

const _$SortOrderEnumMap = {SortOrder.asc: 'asc', SortOrder.desc: 'desc'};
