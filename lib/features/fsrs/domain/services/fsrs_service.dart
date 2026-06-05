import 'dart:math';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/fsrs_card.dart';
import '../models/fsrs_grade.dart';
import '../models/fsrs_result.dart';
import '../models/fsrs_state.dart';

part 'fsrs_service.g.dart';

/// Service implementing the Free Spaced Repetition Scheduler (FSRS v4) mathematical model.
class FSRSService {
  // Default empirical weight parameters [17]
  static const List<double> _w = [
    0.4, 0.6, 2.4, 5.8, 4.93, 0.94, 0.86, 0.01,
    1.49, 0.14, 0.94, 2.18, 0.05, 0.34, 1.26, 0.29, 2.61
  ];

  static const double _f = 19.0 / 81.0;
  static const double _c = -0.5;

  /// Calculate the current Retrievability of a card
  /// R(t, S) = (1 + F * (t / S))^C
  double calculateRetrievability(double daysElapsed, double stability) {
    if (daysElapsed == 0) return 1.0;
    return pow(1.0 + _f * (daysElapsed / stability), _c).toDouble();
  }

  /// Compute review interval to target the desired retention rate Rd
  /// I(Rd) = (S * (Rd^(1/C) - 1)) / F
  int calculateInterval(double stability, {double targetRetention = 0.90}) {
    final interval = (stability * (pow(targetRetention, 1.0 / _c) - 1.0)) / _f;
    return max(1, interval.round());
  }

  double _clampDifficulty(double d) {
    return min(10.0, max(1.0, d));
  }

  /// Evaluates the FSRS algorithm for a given card and grade, returning the updated state and interval.
  FSRSResult evaluateFSRS(FSRSCard card, FSRSGrade grade, {double targetRetention = 0.90}) {
    final now = DateTime.now();

    // Calculate elapsed time in fractional days since last review
    final elapsedMs = now.difference(card.lastReviewDate).inMilliseconds;
    final t = max(0.0, elapsedMs / (1000 * 60 * 60 * 24));

    double nextS = card.stability;
    double nextD = card.difficulty;
    int repsCount = card.repsCount;
    int lapsesCount = card.lapsesCount;
    FSRSState state = card.state;

    if (repsCount == 0) {
      // 1. Initial review: Use base stabilities based on Grade
      nextS = _w[grade.value - 1];
      nextD = _clampDifficulty(_w[1] - exp(_w[2] * (grade.value - 1)) + 1.0);
      state = FSRSState.learning;
    } else {
      // 2. Subsequent reviews: Run state transition equations
      final r = calculateRetrievability(t, card.stability);

      if (grade == FSRSGrade.again) {
        // Failure transition
        final dF = pow(card.difficulty, -_w[3]);
        final sF = pow(card.stability + 1.0, _w[4]) - 1.0;
        final rF = exp(_w[5] * (1.0 - r));

        nextS = max(0.1, (dF * sF * rF * _w[6]).toDouble());
        nextD = _clampDifficulty(card.difficulty + _w[7]);
        lapsesCount++;
        state = FSRSState.learning;
      } else {
        // Success transition
        final h = grade == FSRSGrade.hard ? _w[8] : 1.0;
        final b = grade == FSRSGrade.easy ? _w[9] : 1.0;
        final c = exp(_w[10]);
        final alpha = 1.0 + t * pow(card.difficulty, -_w[11]) * exp(_w[12] * (1.0 - r)) * h * b * c;

        nextS = card.stability * alpha;
        nextD = _clampDifficulty(card.difficulty + _w[13] * (3.0 - grade.value));
        state = FSRSState.review;
      }
    }

    repsCount++;

    final finalInterval = calculateInterval(nextS, targetRetention: targetRetention);
    final dueDate = now.add(Duration(days: finalInterval));

    final updatedCard = card.copyWith(
      stability: nextS,
      difficulty: nextD,
      repsCount: repsCount,
      lapsesCount: lapsesCount,
      state: state,
      lastReviewDate: now,
      dueDate: dueDate,
    );

    return FSRSResult(
      card: updatedCard,
      interval: finalInterval,
    );
  }
}

/// Riverpod provider for the FSRSService, generated via @riverpod.
@riverpod
FSRSService fsrsService(FsrsServiceRef ref) {
  return FSRSService();
}
