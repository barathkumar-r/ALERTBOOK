import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class VerifiedGuidelinesScreen extends StatelessWidget {
  const VerifiedGuidelinesScreen({super.key});

  static const _guidelines = [
    (
      'FEMA / Ready.gov',
      'Emergency Preparedness & Evacuation',
      'Build a 72-hour emergency kit, establish a family communication plan, and follow local evacuation orders immediately.',
    ),
    (
      'NOAA / National Weather Service',
      'Severe Weather & Cyclone Alerts',
      'Monitor official watches and warnings, shelter in an interior room during high winds, and avoid flooded roadways.',
    ),
    (
      'CDC Emergency Preparedness',
      'Health, Water & Sanitation Safety',
      'Use bottled or boiled water after floods, keep a 7-day medication supply, and prevent carbon monoxide exposure.',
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
          'Verified Official Guidelines',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _guidelines.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final g = _guidelines[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: g.$1),
                  const SizedBox(height: 10),
                  Text(g.$2, style: AppTypography.h3),
                  const SizedBox(height: 6),
                  Text(g.$3, style: AppTypography.caption),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
