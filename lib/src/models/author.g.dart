// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Author _$AuthorFromJson(Map<String, dynamic> json) => Author(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  bio: json['bio'] as String,
  notes: json['notes'] as String,
  tenant: json['tenant'] as String,
  photo: json['photo'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$AuthorToJson(Author instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'bio': instance.bio,
  'notes': instance.notes,
  'tenant': instance.tenant,
  'photo': instance.photo,
  'createdAt': instance.createdAt,
};
