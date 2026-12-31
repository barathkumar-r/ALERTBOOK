import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class SafetyInstructionsScreen extends StatefulWidget {
  const SafetyInstructionsScreen({super.key});

  @override
  State<SafetyInstructionsScreen> createState() => _SafetyInstructionsScreenState();
}

class _SafetyInstructionsScreenState extends State<SafetyInstructionsScreen> {
  String _selected = 'Floods';

  static const _data = {
    'Floods': (
      'Clear drains, elevate valuables, and prepare sandbags or barriers.',
      'Move to higher ground. Never walk, swim, or drive through floodwaters.',
      'Avoid downed power lines, boil water if advised, and document damage.',
    ),
    'Earthquakes': (
      'Anchor heavy furniture and identify safe spots under sturdy tables.',
      'Drop, Cover, and Hold On. Stay indoors away from glass and exterior walls.',
      'Expect aftershocks, check for gas leaks, and use text/Alterbook to check in.',
    ),
    'Cyclones': (
      'Trim trees, secure outdoor items, and stock 72-hour emergency supplies.',
      'Stay in an interior room away from windows; monitor official weather updates.',
      'Wait for official all-clear, avoid flooded roads, and watch for fallen debris.',
    ),
    'Fires': (
      'Test smoke alarms, plan two escape routes, and keep extinguishers accessible.',
      'Stay low under smoke, feel doors before opening, and use stairs to evacuate.',
      'Do not re-enter until fire officials clear the building; seek medical care for smoke.',
    ),
  };

  @override
  Widget build(BuildContext context) {
    final current = _data[_selected]!;

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Safety Instructions',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _data.keys.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final type = _data.keys.elementAt(index);
                  final isSelected = _selected == type;
                  return ChoiceChip(
                    label: Text(
                      type,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: AppColors.brandPrimary,
                    backgroundColor: AppColors.bgSurface,
                    onSelected: (_) => setState(() => _selected = type),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  _PhaseCard(phase: 'Before', title: 'Prepare Ahead', body: current.$1),
                  const SizedBox(height: 12),
                  _PhaseCard(phase: 'During', title: 'Stay Safe', body: current.$2),
                  const SizedBox(height: 12),
                  _PhaseCard(phase: 'After', title: 'Recover Safely', body: current.$3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhaseCard extends StatelessWidget {
  const _PhaseCard({
    required this.phase,
    required this.title,
    required this.body,
  });

  final String phase;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return AlterCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AlterBadge(label: phase),
          const SizedBox(height: 10),
          Text(title, style: AppTypography.h3),
          const SizedBox(height: 6),
          Text(body, style: AppTypography.caption),
        ],
      ),
    );
  }
}
