import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const _activity = [
    'New user registration synced',
    'Emergency Directory verified',
    'Awareness Quiz results updated',
    'PDF Safety Guides accessed',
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
          'Admin Overview',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView(
          children: [
            const Row(
              children: [
                Expanded(
                  child: AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Registered Users', style: AppTypography.caption),
                        SizedBox(height: 6),
                        Text('1', style: AppTypography.h2),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Directory Records', style: AppTypography.caption),
                        SizedBox(height: 6),
                        Text(
                          '4',
                          style: TextStyle(
                            color: AppColors.brandSoftText,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Learning Statistics', style: AppTypography.caption),
                  SizedBox(height: 6),
                  Text('1 active learner · Avg Quiz 3.0/4', style: AppTypography.h3),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Recent Platform Activity', style: AppTypography.h3),
                  const SizedBox(height: 12),
                  ..._activity.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          const Icon(Icons.circle, size: 7, color: AppColors.brandIndigo),
                          const SizedBox(width: 10),
                          Expanded(child: Text(item, style: AppTypography.caption)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
