import 'package:freezed_annotation/freezed_annotation.dart';
import 'fsrs_card.dart';

part 'fsrs_result.freezed.dart';
part 'fsrs_result.g.dart';

@freezed
class FSRSResult with _$FSRSResult {
  const factory FSRSResult({
    required FSRSCard card,
    required int interval,
  }) = _FSRSResult;

  factory FSRSResult.fromJson(Map<String, dynamic> json) => _$FSRSResultFromJson(json);
}
