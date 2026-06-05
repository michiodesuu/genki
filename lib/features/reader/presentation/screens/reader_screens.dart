import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Library')), body: const Center(child: Text('Curated + mined texts')));
}

class ReadingScreen extends StatelessWidget {
  const ReadingScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Reading')), body: const Center(child: Text('Annotated passage (color-coded)')));
}

class DebriefScreen extends StatelessWidget {
  const DebriefScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Debrief')), body: const Center(child: Text('Words encountered, new cards to mine')));
}
