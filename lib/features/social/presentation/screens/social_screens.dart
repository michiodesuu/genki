import 'package:flutter/material.dart';

class SocialHubScreen extends StatelessWidget {
  const SocialHubScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Social Hub')), body: const Center(child: Text('Friend activity, no infinite scroll')));
}

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Leaderboard')), body: const Center(child: Text('Weekly Sakura League ranking')));
}

class FriendsListScreen extends StatelessWidget {
  const FriendsListScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Friends List')), body: const Center(child: Text('All friends, streak status')));
}

class FriendProfileScreen extends StatelessWidget {
  const FriendProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Friend Profile')), body: const Center(child: Text('Their stats, streak, level')));
}
