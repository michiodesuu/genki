import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/heatmap_provider.dart';

class ActivityHeatmap extends ConsumerWidget {
  const ActivityHeatmap({super.key});

  static const List<Color> _themeColors = [
    Color(0xFF2D2D2D), // 0: empty
    Color(0xFF5E5E5E), // 1: low
    Color(0xFF8D8D8D), // 2: med
    Color(0xFFC7C7C7), // 3: high
    Color(0xFFF3F3EA), // 4: max (bright cream)
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heatmapAsync = ref.watch(heatmapProvider);

    return heatmapAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
      data: (cells) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF141414), // dark bg
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('ACTIVITY · 活動 · LAST 12 WK', style: TextStyle(color: Colors.grey, fontFamily: 'Geist Mono', fontSize: 10, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              
              SizedBox(
                height: 120,
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7, 
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemCount: cells.length,
                  itemBuilder: (context, index) {
                    final cell = cells[index];
                    return Tooltip(
                      message: '${cell.count} cards on ${cell.date.toString().split(' ')[0]}',
                      child: Container(
                        decoration: BoxDecoration(
                          color: _themeColors[cell.intensity],
                          borderRadius: BorderRadius.circular(2),
                          border: cell.isToday
                              ? Border.all(color: Colors.redAccent, width: 1.5)
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
