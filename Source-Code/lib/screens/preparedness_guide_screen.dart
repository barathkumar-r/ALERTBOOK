import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class PreparednessGuideScreen extends StatefulWidget {
  const PreparednessGuideScreen({super.key});

  @override
  State<PreparednessGuideScreen> createState() => _PreparednessGuideScreenState();
}

class _PreparednessGuideScreenState extends State<PreparednessGuideScreen> {
  final Set<String> _checked = {};

  static const _steps = [
    (
      '1. Family & Circle Plan',
      'Establish Communication & Meeting Points',
      [
        'Choose two meeting spots: one near home and one outside your neighborhood.',
        'Designate an out-of-area contact everyone can message if local lines are busy.',
        'Save verified emergency numbers in your Alterbook Emergency Directory.',
      ],
    ),
    (
      '2. Go-Bag & Supplies',
      'Pack Essential 72-Hour Supplies',
      [
        'Water (1 gallon per person per day), non-perishable food, and manual can opener.',
        'First-aid kit, prescription medications, flashlight, and backup power bank.',
        'Copies of IDs, insurance, and cash in a waterproof pouch.',
      ],
    ),
    (
      '3. Home Readiness',
      'Secure Your Living Space',
      [
        'Learn how to shut off gas, water, and main electrical breakers safely.',
        'Anchor heavy shelves, water heaters, and appliances to wall studs.',
        'Test smoke and carbon monoxide alarms monthly.',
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
          'Preparedness Guide',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _steps.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final step = _steps[index];
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: step.$1),
                  const SizedBox(height: 10),
                  Text(step.$2, style: AppTypography.h3),
                  const SizedBox(height: 10),
                  ...step.$3.map((item) {
                    final isDone = _checked.contains(item);
                    return CheckboxListTile(
                      value: isDone,
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            _checked.add(item);
                          } else {
                            _checked.remove(item);
                          }
                        });
                      },
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: AppColors.brandPrimary,
                      title: Text(
                        item,
                        style: AppTypography.caption.copyWith(
                          decoration: isDone ? TextDecoration.lineThrough : null,
                          color: isDone ? const Color(0xFF475569) : AppColors.textSecondary,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
