import 'package:flutter/material.dart';

class StorefrontScreen extends StatelessWidget {
  const StorefrontScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Storefront')), body: const Center(child: Text('Seasonal featured item + power-ups')));
}

class GetGemsScreen extends StatelessWidget {
  const GetGemsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Get Gems')), body: const Center(child: Text('IAP tiers (¥100→¥5000)')));
}

class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Item Detail')), body: const Center(child: Text('Power-up description + purchase')));
}

class CosmeticsScreen extends StatelessWidget {
  const CosmeticsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Cosmetics')), body: const Center(child: Text('Avatar kanji, paper tones, seal ink colors')));
}
