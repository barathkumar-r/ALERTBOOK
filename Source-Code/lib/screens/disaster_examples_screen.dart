import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class DisasterExamplesScreen extends StatefulWidget {
  const DisasterExamplesScreen({super.key});

  @override
  State<DisasterExamplesScreen> createState() => _DisasterExamplesScreenState();
}

class _DisasterExamplesScreenState extends State<DisasterExamplesScreen> {
  final Set<int> _revealed = {};

  static const _scenarios = [
    (
      'Floods',
      'Riverbank Flash Flood',
      'Heavy overnight rain causes water to rise rapidly near a residential street while power flickers.',
      'Move family and go-bag to the second floor or higher ground, unplug main electronics if safe, and send an Alterbook Check-In.',
    ),
    (
      'Earthquakes',
      'Midday Tremor Indoors',
      'A 5.8 magnitude tremor shakes a multi-story building; ceiling tiles and books begin falling.',
      'Drop under a sturdy desk, cover your head and neck, hold on until shaking stops, then use stairs—never elevators—to exit.',
    ),
    (
      'Cyclones',
      'Coastal Storm Surge',
      'Authorities issue a cyclone warning with 110 km/h winds expected within 4 hours.',
      'Bring loose patio items inside, charge power banks, fill clean water containers, and shelter in an interior windowless room.',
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
          'Emergency Scenarios',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: ListView.separated(
          itemCount: _scenarios.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _scenarios[index];
            final isShown = _revealed.contains(index);
            return AlterCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AlterBadge(label: item.$1),
                  const SizedBox(height: 10),
                  Text(item.$2, style: AppTypography.h3),
                  const SizedBox(height: 6),
                  Text(item.$3, style: AppTypography.caption),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        if (isShown) {
                          _revealed.remove(index);
                        } else {
                          _revealed.add(index);
                        }
                      });
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      isShown ? 'Hide Safe Response' : 'View Safe Response',
                      style: const TextStyle(color: AppColors.brandSoftText, fontSize: 13),
                    ),
                  ),
                  if (isShown)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.brandIndigo.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.brandIndigo.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        item.$4,
                        style: const TextStyle(
                          color: Color(0xFFC7D2FE),
                          fontSize: 12,
                          height: 1.4,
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
