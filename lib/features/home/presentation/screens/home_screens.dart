import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Genki Hub'),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () => context.push('/settings/hub')),
        ],
      ),
      body: Center(
        child: Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: () => context.push('/review/start'), child: const Text('Begin Review (復習)')),
            ElevatedButton(onPressed: () => context.push('/lessons/journey'), child: const Text('Lessons (課程)')),
            ElevatedButton(onPressed: () => context.push('/grammar/index'), child: const Text('Grammar (文法)')),
            ElevatedButton(onPressed: () => context.push('/reader/library'), child: const Text('Reader (読み物)')),
            ElevatedButton(onPressed: () => context.push('/writing/home'), child: const Text('Writing (書写)')),
            ElevatedButton(onPressed: () => context.push('/kg/home'), child: const Text('Graph (図)')),
            ElevatedButton(onPressed: () => context.push('/mining/home'), child: const Text('Mine (採掘)')),
            ElevatedButton(onPressed: () => context.push('/stats/dashboard'), child: const Text('Progress (統計)')),
            ElevatedButton(onPressed: () => context.push('/shop/storefront'), child: const Text('Shop (店)')),
            ElevatedButton(onPressed: () => context.push('/social/hub'), child: const Text('Companions (仲間)')),
          ],
        ),
      ),
    );
  }
}
