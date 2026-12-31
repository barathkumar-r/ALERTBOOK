import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class EmergencyKitScreen extends StatelessWidget {
  const EmergencyKitScreen({super.key});

  static const _items = [
    (
      'Sustenance',
      'Clean Water & Food',
      '1 gallon of water per person per day and 3 days of non-perishable food.',
    ),
    (
      'Medical',
      'First-Aid Kit & Medications',
      'Bandages, antiseptic wipes, pain relievers, and a 7-day supply of prescriptions.',
    ),
    (
      'Power & Light',
      'Flashlight & Power Bank',
      'Safe illumination during outages and backup charging for emergency communication.',
    ),
    (
      'Signaling & Utility',
      'Whistle & Multi-Tool',
      'Signal rescuers if trapped and shut off utilities or open supplies.',
    ),
    (
      'Records',
      'Documents & Cash',
      'Waterproof copies of IDs, insurance policies, and small bills when ATMs are down.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Emergency Kit Guide',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final entry = _items[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: entry.$1),
                  const SizedBox(height: 10),
                  Text(entry.$2, style: AppTypography.h3),
                  const SizedBox(height: 6),
                  Text(entry.$3, style: AppTypography.caption),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
