import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const _resources = [
    (
      'Verified Number',
      'National Emergency Line',
      '911',
      'Immediate dispatch for police, fire, and emergency medical services.',
    ),
    (
      'Verified Number',
      'Suicide & Crisis Lifeline',
      '988',
      'Free, confidential 24/7 support for people in distress or crisis.',
    ),
    (
      'Verified Number',
      'Poison Control Center',
      '1-800-222-1222',
      '24/7 expert guidance for poisoning and chemical exposure emergencies.',
    ),
    (
      'Official Resource',
      'FEMA Disaster Assistance',
      '1-800-621-3362 · DisasterAssistance.gov',
      'Federal disaster relief, shelter locator, and recovery applications.',
    ),
    (
      'Official Resource',
      'American Red Cross',
      '1-800-733-2767 · redcross.org',
      'Emergency shelter, family reunification, and disaster relief support.',
    ),
    (
      'Official Resource',
      'SAMHSA Disaster Distress',
      '1-800-985-5990',
      '24/7 crisis counseling for people experiencing emotional distress after disasters.',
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
          'Help Center',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _resources.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _resources[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: item.$1),
                  const SizedBox(height: 10),
                  Text(item.$2, style: AppTypography.h3),
                  const SizedBox(height: 4),
                  Text(
                    item.$3,
                    style: const TextStyle(
                      color: AppColors.brandSoftText,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(item.$4, style: AppTypography.caption),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
