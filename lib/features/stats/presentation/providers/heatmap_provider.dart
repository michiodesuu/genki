import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/database/daos/activity_dao.dart';

class HeatmapCell {
  final DateTime date;
  final int count;
  final int intensity; // 0 (empty) to 4 (brightest)
  final bool isToday;

  HeatmapCell(this.date, this.count, this.intensity, this.isToday);
}

final heatmapProvider = StreamProvider<List<HeatmapCell>>((ref) {
  final activityDao = ref.watch(activityDaoProvider);
  
  return activityDao.watchActivityLast12Weeks().map((activityMap) {
    final cells = <HeatmapCell>[];
    final today = DateTime.now();
    
    // Go back 84 days and find the "Monday" of that week to make the grid align
    final startDate = today.subtract(const Duration(days: 84));
    final firstMonday = startDate.subtract(Duration(days: startDate.weekday - 1));

    // Find the max value to calculate relative intensity
    int maxReviews = 1;
    if (activityMap.isNotEmpty) {
      maxReviews = activityMap.values.reduce((a, b) => a > b ? a : b);
    }

    // Create all 84 cells (12 weeks * 7 days)
    for (int i = 0; i < 84; i++) {
      final currentDate = firstMonday.add(Duration(days: i));
      final dateKey = DateFormat('yyyy-MM-dd').format(currentDate);
      final count = activityMap[dateKey] ?? 0;
      
      // Calculate intensity 0-4
      int intensity = 0;
      if (count > 0) {
        intensity = (count / maxReviews * 4).ceil();
        if (intensity == 0) intensity = 1;
      }

      cells.add(HeatmapCell(
        currentDate,
        count,
        intensity,
        currentDate.year == today.year && currentDate.month == today.month && currentDate.day == today.day,
      ));
    }
    return cells;
  });
});
