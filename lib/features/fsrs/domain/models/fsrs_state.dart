import 'package:freezed_annotation/freezed_annotation.dart';

enum FSRSState {
  @JsonValue('new')
  newState,
  @JsonValue('learning')
  learning,
  @JsonValue('review')
  review,
  @JsonValue('suspended')
  suspended,
}
