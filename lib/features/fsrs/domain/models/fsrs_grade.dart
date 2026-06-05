import 'package:freezed_annotation/freezed_annotation.dart';

enum FSRSGrade {
  @JsonValue(1)
  again,
  @JsonValue(2)
  hard,
  @JsonValue(3)
  good,
  @JsonValue(4)
  easy,
}

extension FSRSGradeExtension on FSRSGrade {
  int get value {
    switch (this) {
      case FSRSGrade.again:
        return 1;
      case FSRSGrade.hard:
        return 2;
      case FSRSGrade.good:
        return 3;
      case FSRSGrade.easy:
        return 4;
    }
  }
}
