// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kg_edge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KgEdgeImpl _$$KgEdgeImplFromJson(Map<String, dynamic> json) => _$KgEdgeImpl(
      id: json['id'] as String,
      sourceId: json['sourceId'] as String,
      targetId: json['targetId'] as String,
      relationType: json['relationType'] as String,
      confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$KgEdgeImplToJson(_$KgEdgeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sourceId': instance.sourceId,
      'targetId': instance.targetId,
      'relationType': instance.relationType,
      'confidence': instance.confidence,
      'metadata': instance.metadata,
    };
