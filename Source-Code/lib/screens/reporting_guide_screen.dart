import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class ReportingGuideScreen extends StatelessWidget {
  const ReportingGuideScreen({super.key});

  static const _items = [
    (
      '911 · Police / Fire / Medical',
      'Life-threatening emergencies, active fires, or crimes in progress.',
      'State your exact location first, describe the emergency clearly, and stay on the line until the dispatcher tells you to hang up.',
    ),
    (
      '311 / Local Municipal Hotline',
      'Downed trees, blocked roads, power outages, or non-urgent hazards.',
      'Provide the nearest street intersection, hazard type, and whether power lines or water mains are affected.',
    ),
    (
      'Poison Control / Utility Emergency',
      'Chemical exposure, gas leaks, or downed electrical lines.',
      'Move to a safe distance first, then call the specialized hotline with the substance name or utility pole/meter location.',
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
          'Emergency Reporting Guide',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _items[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: item.$1),
                  const SizedBox(height: 10),
                  const Text('When to Call', style: AppTypography.h3),
                  const SizedBox(height: 4),
                  Text(item.$2, style: AppTypography.caption),
                  const SizedBox(height: 10),
                  const Text(
                    'What to Share',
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
