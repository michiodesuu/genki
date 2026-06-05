// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fsrs_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FSRSCardImpl _$$FSRSCardImplFromJson(Map<String, dynamic> json) =>
    _$FSRSCardImpl(
      difficulty: (json['difficulty'] as num).toDouble(),
      stability: (json['stability'] as num).toDouble(),
      lastReviewDate: DateTime.parse(json['lastReviewDate'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      repsCount: (json['repsCount'] as num).toInt(),
      lapsesCount: (json['lapsesCount'] as num).toInt(),
      state: $enumDecode(_$FSRSStateEnumMap, json['state']),
    );

Map<String, dynamic> _$$FSRSCardImplToJson(_$FSRSCardImpl instance) =>
    <String, dynamic>{
      'difficulty': instance.difficulty,
      'stability': instance.stability,
      'lastReviewDate': instance.lastReviewDate.toIso8601String(),
      'dueDate': instance.dueDate.toIso8601String(),
      'repsCount': instance.repsCount,
      'lapsesCount': instance.lapsesCount,
      'state': _$FSRSStateEnumMap[instance.state]!,
    };

const _$FSRSStateEnumMap = {
  FSRSState.newState: 'new',
  FSRSState.learning: 'learning',
  FSRSState.review: 'review',
  FSRSState.suspended: 'suspended',
};
