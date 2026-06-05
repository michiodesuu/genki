import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class RedemptionScreen extends ConsumerStatefulWidget {
  final String? token;

  const RedemptionScreen({super.key, this.token});

  @override
  ConsumerState<RedemptionScreen> createState() => _RedemptionScreenState();
}

class _RedemptionScreenState extends ConsumerState<RedemptionScreen> {
  String _status = 'Verifying your purchase...';

  @override
  void initState() {
    super.initState();
    _processRedemption();
  }

  /// Replicates the React Native RevenueCat redemption logic using the Flutter SDK
  Future<void> _processRedemption() async {
    if (widget.token == null || widget.token!.isEmpty) {
      setState(() => _status = 'Invalid redemption token.');
      return;
    }

    try {
      final redemption =
          await Purchases.parseAsWebPurchaseRedemption(widget.token!) ??
              WebPurchaseRedemption(widget.token!);
      final result = await Purchases.redeemWebPurchase(redemption);

      if (result is WebPurchaseRedemptionSuccess) {
        final customerInfo = result.customerInfo;
        if (customerInfo.entitlements.all['pro']?.isActive == true) {
          if (mounted) {
            context.go('/onboarding/success');
          }
        } else {
          setState(() => _status =
              'Redemption successful, but Pro entitlement not active.');
        }
      } else if (result is WebPurchaseRedemptionError) {
        setState(
            () => _status = 'Web redemption failed: ${result.error.message}');
      } else if (result is WebPurchaseRedemptionPurchaseBelongsToOtherUser) {
        setState(() => _status = 'This purchase belongs to another user.');
      } else if (result is WebPurchaseRedemptionInvalidToken) {
        setState(() => _status = 'Invalid redemption token.');
      } else if (result is WebPurchaseRedemptionExpired) {
        setState(() {
          _status =
              'This redemption link expired. A new link was sent to ${result.obfuscatedEmail}.';
        });
      }
    } catch (e) {
      setState(() => _status = 'Web redemption failed: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(_status),
          ],
        ),
      ),
    );
  }
}
