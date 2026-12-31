import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class DisasterLessonsScreen extends StatelessWidget {
  const DisasterLessonsScreen({super.key});

  static const _lessons = [
    (
      'Floods',
      'Rising water levels, flash flood warnings, clogged drainage.',
      'Move to higher ground immediately. Never walk or drive through floodwater.',
    ),
    (
      'Earthquakes',
      'Sudden ground shaking, rumbling, swaying fixtures.',
      'Drop, Cover, and Hold On under sturdy furniture away from windows.',
    ),
    (
      'Cyclones',
      'Severe wind advisories, rapid pressure drop, storm surge alerts.',
      'Secure loose outdoor items, board windows, and shelter in an interior room.',
    ),
    (
      'Fires',
      'Smoke, heat, fire alarms, or electrical burning odor.',
      'Stay low under smoke, use stairs (never elevators), and evacuate to a safe zone.',
    ),
    (
      'Other Hazards',
      'Landslides, chemical spills, heatwaves, or downed power lines.',
      'Follow local authority advisories, stay clear of hazard zones, and check in.',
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
          'Disaster Identification',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _lessons.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _lessons[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: item.$1),
                  const SizedBox(height: 10),
                  const Text('Warning Signs', style: AppTypography.h3),
                  const SizedBox(height: 4),
                  Text(item.$2, style: AppTypography.caption),
                  const SizedBox(height: 10),
                  const Text(
                    'Immediate Action',
                    style: TextStyle(
                      color: AppColors.brandSoftText,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(item.$3, style: AppTypography.caption),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
