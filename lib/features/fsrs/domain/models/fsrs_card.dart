import 'package:freezed_annotation/freezed_annotation.dart';
import 'fsrs_state.dart';

part 'fsrs_card.freezed.dart';
part 'fsrs_card.g.dart';

@freezed
class FSRSCard with _$FSRSCard {
  const factory FSRSCard({
    required double difficulty,
    required double stability,
    required DateTime lastReviewDate,
    required DateTime dueDate,
    required int repsCount,
    required int lapsesCount,
    required FSRSState state,
  }) = _FSRSCard;

  factory FSRSCard.fromJson(Map<String, dynamic> json) => _$FSRSCardFromJson(json);
}
