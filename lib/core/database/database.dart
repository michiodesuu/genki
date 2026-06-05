import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'tables/users.dart';
import 'tables/cards.dart';
import 'tables/knowledge_graph.dart';
import 'tables/study_events.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Users, Cards, KGNodes, KGEdges, StudyEvents])
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (details) async {
        // Ensure foreign keys are enabled for SQLite
        await customStatement('PRAGMA foreign_keys = ON;');
        // Enable WAL mode for fast concurrent operations as specified in the blueprint
        await customStatement('PRAGMA journal_mode = WAL;');
      },
    );
  }

  // === Stream Queries for Reactive UI Updates ===

  /// Stream due cards for a specific user. The UI will automatically update
  /// whenever cards are reviewed and their due dates change.
  Stream<List<Card>> watchDueCards(String userId) {
    final now = DateTime.now();
    return (select(cards)..where((c) => c.userId.equals(userId) & c.dueDate.isSmallerOrEqualValue(now))).watch();
  }

  // === Event-Sourcing Implementation ===

  /// Appends a new immutable study event to the local log for rapid, conflict-free sync.
  /// Execution time is typically sub-10ms since we avoid updating existing card rows immediately.
  Future<void> appendStudyEvent(StudyEventsCompanion event) async {
    await into(studyEvents).insert(event);
  }

  /// Compacts synchronized events. Can be run in a background isolate.
  Future<void> clearSyncedEvents() async {
    await (delete(studyEvents)..where((e) => e.dirty.equals(false))).go();
  }
}

/// Riverpod Provider for the Drift Database instance
@Riverpod(keepAlive: true)
AppDatabase appDatabase(AppDatabaseRef ref) {
  // Normally you would inject a NativeDatabase (like SQLCipher) here.
  throw UnimplementedError('Initialize with encrypted NativeDatabase during app startup');
}
