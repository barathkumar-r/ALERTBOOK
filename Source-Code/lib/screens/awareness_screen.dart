import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class AwarenessScreen extends StatelessWidget {
  const AwarenessScreen({super.key});

  static const _modules = [
    (
      'Disaster Management',
      'Respond & Recover Together',
      [
        'Follow official local alerts and evacuation routes immediately.',
        'Use Alterbook Check-In to let your trusted circle know your status.',
        'Conserve device battery and keep offline emergency numbers handy.',
      ],
    ),
    (
      'Preparedness',
      '72-Hour Readiness Kit',
      [
        'Store at least 3 days of water, non-perishable food, and medications.',
        'Keep a flashlight, power bank, first-aid kit, and key documents.',
        'Agree on a family or circle meeting point before an emergency occurs.',
      ],
    ),
    (
      'Community Safety',
      'Look Out for Neighbors',
      [
        'Check on elderly, disabled, or isolated neighbors during severe weather.',
        'Share verified updates only—avoid spreading unconfirmed rumors.',
        'Report hazards, downed lines, or blocked roads to local authorities.',
      ],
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
          'Awareness & Preparedness',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _modules.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final mod = _modules[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: mod.$1),
                  const SizedBox(height: 10),
                  Text(mod.$2, style: AppTypography.h3),
                  const SizedBox(height: 10),
                  ...mod.$3.map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• ', style: TextStyle(color: AppColors.brandSoftText)),
                          Expanded(child: Text(point, style: AppTypography.caption)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
