// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kg_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KgNodeImpl _$$KgNodeImplFromJson(Map<String, dynamic> json) => _$KgNodeImpl(
      id: json['id'] as String,
      label: json['label'] as String,
      name: json['name'] as String,
      properties: json['properties'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$$KgNodeImplToJson(_$KgNodeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'name': instance.name,
      'properties': instance.properties,
    };
