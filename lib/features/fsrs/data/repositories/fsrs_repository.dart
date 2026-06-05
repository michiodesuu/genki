import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/database.dart';
import '../../domain/models/fsrs_card.dart';
import '../../domain/models/fsrs_grade.dart';
import '../../domain/models/fsrs_state.dart';
import '../../domain/services/fsrs_service.dart';

part 'fsrs_repository.g.dart';

/// Repository that bridges the FSRS Domain mathematical service with the local Drift database.
/// Implements the Event-Sourcing pattern by logging offline actions securely.
class FSRSRepository {
  final AppDatabase _db;
  final FSRSService _fsrsService;

  FSRSRepository(this._db, this._fsrsService);

  /// Retrieves a card by ID.
  Future<FSRSCard?> getCard(String cardId) async {
    final query = _db.select(_db.cards)..where((c) => c.id.equals(cardId));
    final result = await query.getSingleOrNull();

    if (result == null) return null;

    return FSRSCard(
      difficulty: result.difficulty,
      stability: result.stability,
      // Fallback logic for dates
      lastReviewDate: result.dueDate,
      dueDate: result.dueDate,
      repsCount: result.repsCount,
      lapsesCount: result.lapsesCount,
      state: FSRSState.values.firstWhere(
        (e) => e.name == result.state,
        orElse: () => FSRSState.newState,
      ),
    );
  }

  /// Evaluates a review using the FSRS mathematical model and logs it as an immutable event.
  /// Uses event-sourcing for conflict-free sync.
  Future<void> logReview(String userId, FSRSCard card, String cardId, FSRSGrade grade, {int durationMs = 0}) async {
    // 1. Run the Domain math
    final result = _fsrsService.evaluateFSRS(card, grade);

    // 2. Log the offline event securely in an append-only transaction
    final eventId = const Uuid().v4();
    final event = StudyEventsCompanion.insert(
      id: eventId,
      userId: userId,
      cardId: Value(cardId),
      eventType: 'LOG_REVIEW',
      ratingScore: Value(grade.value),
      reviewDurationMs: Value(durationMs),
      dirty: const Value(true),
      deviceSeq: 1, // Realistically fetch monotonic sequence counter here
      happenedAt: DateTime.now(),
    );

    // 3. Provide immediate UI consistency and offline logging via a local transaction
    await _db.transaction(() async {
      await _db.appendStudyEvent(event);
      
      // Update local card state for immediate Drift watch() reactions.
      // This acts as a materialized view of the log for the UI.
      await (_db.update(_db.cards)..where((c) => c.id.equals(cardId))).write(
        CardsCompanion(
          dueDate: Value(result.card.dueDate),
          difficulty: Value(result.card.difficulty),
          stability: Value(result.card.stability),
          repsCount: Value(result.card.repsCount),
          lapsesCount: Value(result.card.lapsesCount),
          state: Value(result.card.state.name),
        ),
      );
    });
  }
}

/// Riverpod Provider tying together the Database and FSRS Domain logic
@riverpod
FSRSRepository fsrsRepository(FsrsRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  final fsrsService = ref.watch(fsrsServiceProvider);
  return FSRSRepository(db, fsrsService);
}
