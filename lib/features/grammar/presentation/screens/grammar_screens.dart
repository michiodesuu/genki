import 'package:flutter/material.dart';

class GrammarIndexScreen extends StatelessWidget {
  const GrammarIndexScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Grammar Index')), body: const Center(child: Text('All grammar points sorted by JLPT level')));
}

class PointDetailScreen extends StatelessWidget {
  const PointDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Point Detail')), body: const Center(child: Text('Meaning, nuance, example sentences')));
}

class NuanceCompareScreen extends StatelessWidget {
  const NuanceCompareScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Nuance Compare')), body: const Center(child: Text('Two similar patterns side by side')));
}

class ClozePracticeScreen extends StatelessWidget {
  const ClozePracticeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Cloze Practice')), body: const Center(child: Text('Fill-in-the-blank drills')));
}
