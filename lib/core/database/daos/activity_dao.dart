import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database.dart';

class ActivityDao {
  final AppDatabase db;
  ActivityDao(this.db);

  /// Returns a Map<String, int> such as {'2026-06-01': 40, '2026-06-02': 15}
  Stream<Map<String, int>> watchActivityLast12Weeks() {
    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 84));

    final query = db.customSelect(
      '''
      SELECT DATE(happened_at, 'unixepoch') AS review_date, COUNT(*) AS count
      FROM study_events
      WHERE happened_at >= ? AND event_type = 'LOG_REVIEW'
      GROUP BY review_date
      ''',
      variables: [Variable.withInt(startDate.millisecondsSinceEpoch ~/ 1000)],
      readsFrom: {db.studyEvents},
    );

    return query.watch().map((rows) {
      final map = <String, int>{};
      for (final row in rows) {
        map[row.read<String>('review_date')] = row.read<int>('count');
      }
      return map;
    });
  }
}

final activityDaoProvider = Provider<ActivityDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ActivityDao(db);
});
