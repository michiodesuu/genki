import 'package:flutter/material.dart';

class WritingHomeScreen extends StatelessWidget {
  const WritingHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Writing Home')), body: const Center(child: Text('Queue of kanji ready to practice')));
}

class WatchStrokeScreen extends StatelessWidget {
  const WatchStrokeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Watch Stroke')), body: const Center(child: Text('Animated stroke playback')));
}

class GuidedTraceScreen extends StatelessWidget {
  const GuidedTraceScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Guided Trace')), body: const Center(child: Text('Ghost kanji underneath your trace')));
}

class FreeRecallScreen extends StatelessWidget {
  const FreeRecallScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Free Recall')), body: const Center(child: Text('Blank square, you draw from memory')));
}

class StrokeCheckScreen extends StatelessWidget {
  const StrokeCheckScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Stroke Check')), body: const Center(child: Text('AI compares your strokes')));
}

class WritingCompleteScreen extends StatelessWidget {
  const WritingCompleteScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Complete')), body: const Center(child: Text('Accuracy score')));
}
