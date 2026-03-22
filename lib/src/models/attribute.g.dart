// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attribute.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Attribute _$AttributeFromJson(Map<String, dynamic> json) => Attribute(
  id: (json['id'] as num).toInt(),
  shortName: json['shortName'] as String,
  dataType: json['dataType'] as String,
  keyTitle: json['keyTitle'] as String,
  keyValueTitle: json['keyValueTitle'] as String?,
  parsedValue: json['parsedValue'] as String?,
);

Map<String, dynamic> _$AttributeToJson(Attribute instance) => <String, dynamic>{
  'id': instance.id,
  'shortName': instance.shortName,
  'dataType': instance.dataType,
  'keyTitle': instance.keyTitle,
  'keyValueTitle': instance.keyValueTitle,
  'parsedValue': instance.parsedValue,
};
