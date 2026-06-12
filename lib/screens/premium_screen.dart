import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../design/glass_card.dart';
import '../design/theme.dart';
import '../services/purchase_service.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Close button
          Positioned(
            top: 60,
            right: 24,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white70),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Crown Icon
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.star, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Drift Premium',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'One-time. No subscriptions. Yours forever.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  // Benefits
                  _buildBenefit('36 sleep sounds to explore'),
                  _buildBenefit('Layer up to 4 sounds at once'),
                  _buildBenefit('Save your perfect custom mixes'),
                  _buildBenefit('Home screen widget'),
                  _buildBenefit('8-hour extended sleep timer'),
                  const SizedBox(height: 48),
                  const Text(
                    '\$4.99',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: DriftTheme.accent,
                    ),
                  ),
                  const Text(
                    'One-time purchase',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white38,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: GlassCard(
                      borderRadius: 28,
                      isActive: true,
                      child: TextButton(
                        onPressed: () async {
                          final success = await context.read<PurchaseService>().purchasePremium();
                          if (success && context.mounted) {
                            Navigator.pop(context);
                          }
                        },
                        child: const Text(
                          'Unlock Drift Premium',
                          style: TextStyle(
                            color: DriftTheme.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.read<PurchaseService>().restorePurchases(),
                    child: const Text(
                      'Restore Purchase',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white38,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefit(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: DriftTheme.accent, size: 18),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
