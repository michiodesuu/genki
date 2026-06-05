import 'package:flutter/material.dart';

class SessionStartScreen extends StatelessWidget {
  const SessionStartScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Session Start')), body: const Center(child: Text('Summary of due cards')));
}

class CardFrontScreen extends StatelessWidget {
  const CardFrontScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Card Front')), body: const Center(child: Text('Massive Kanji')));
}

class CardRevealedScreen extends StatelessWidget {
  const CardRevealedScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Card Revealed')), body: const Center(child: Text('Reading + Meaning (Akashīto)')));
}

class VocabCardScreen extends StatelessWidget {
  const VocabCardScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Vocab Card')), body: const Center(child: Text('Mined Source Context')));
}

class AgainFeedbackScreen extends StatelessWidget {
  const AgainFeedbackScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Feedback')), body: const Center(child: Text('Error Animation')));
}

class PauseSheetScreen extends StatelessWidget {
  const PauseSheetScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Paused')), body: const Center(child: Text('Mid-session exit options')));
}

class OutOfHeartsScreen extends StatelessWidget {
  const OutOfHeartsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Out of Hearts')), body: const Center(child: Text('Gem spend to continue')));
}

class SessionCompleteScreen extends StatelessWidget {
  const SessionCompleteScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Session Complete')), body: const Center(child: Text('Stats + XP Earned')));
}
