import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class PdfResourcesScreen extends StatelessWidget {
  const PdfResourcesScreen({super.key});

  static const _guides = [
    (
      'Preparedness',
      '72-Hour Emergency Kit Checklist',
      '2 pages · PDF',
      '1. Water: 1 gallon per person per day (3-day supply).\n'
          '2. Food: Non-perishable, ready-to-eat items + manual can opener.\n'
          '3. Medical: First-aid kit, 7-day prescriptions, antiseptic wipes.\n'
          '4. Power: Flashlight, extra batteries, charged power bank.\n'
          '5. Records: Waterproof copies of IDs, insurance, and cash.',
    ),
    (
      'Safety Plan',
      'Family Communication & Evacuation Plan',
      '3 pages · PDF',
      '• Primary Meeting Point: Front yard / neighborhood park.\n'
          '• Out-of-Area Contact: Designate one trusted person outside your city.\n'
          '• Emergency Numbers: 911 (Emergency), 988 (Crisis), 1-800-222-1222.\n'
          '• Evacuation: Grab go-bag, shut off utilities if instructed, and check in.',
    ),
    (
      'Safety Guide',
      'Flood, Earthquake & Fire Quick Guide',
      '4 pages · PDF',
      'FLOODS: Move to higher ground. Never walk or drive through floodwater.\n'
          'EARTHQUAKES: Drop, Cover, and Hold On under sturdy furniture.\n'
          'FIRES: Stay low under smoke, use stairs, and evacuate immediately.',
    ),
  ];

  void _showPreview(BuildContext context, (String, String, String, String) guide) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.bgSurface,
        title: Text(guide.$2, style: AppTypography.h3),
        content: SingleChildScrollView(
          child: Text(guide.$4, style: AppTypography.caption),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: AppColors.brandSoftText)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'PDF Safety Guides',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _guides.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final guide = _guides[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AlterBadge(label: guide.$1),
                      Text(guide.$3, style: AppTypography.caption),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(guide.$2, style: AppTypography.h3),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AlterButton(
                          label: 'View',
                          variant: AlterButtonVariant.secondary,
                          onPressed: () => _showPreview(context, guide),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AlterButton(
                          label: 'Download PDF',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Saved ${guide.$2}.pdf'),
                                backgroundColor: AppColors.brandPrimary,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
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
