// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fsrs_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FSRSResultImpl _$$FSRSResultImplFromJson(Map<String, dynamic> json) =>
    _$FSRSResultImpl(
      card: FSRSCard.fromJson(json['card'] as Map<String, dynamic>),
      interval: (json['interval'] as num).toInt(),
    );

Map<String, dynamic> _$$FSRSResultImplToJson(_$FSRSResultImpl instance) =>
    <String, dynamic>{
      'card': instance.card,
      'interval': instance.interval,
    };
