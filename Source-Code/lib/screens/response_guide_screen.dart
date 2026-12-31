import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class ResponseGuideScreen extends StatefulWidget {
  const ResponseGuideScreen({super.key});

  @override
  State<ResponseGuideScreen> createState() => _ResponseGuideScreenState();
}

class _ResponseGuideScreenState extends State<ResponseGuideScreen> {
  String _selected = 'Medical Emergency';

  static const _guides = {
    'Medical Emergency': [
      'Check the scene for safety before approaching.',
      'Call 911 (or local emergency number) and state your exact location.',
      'If trained, begin CPR or apply direct pressure to severe bleeding.',
      'Stay on the line with dispatch until help arrives.',
    ],
    'Power Outage': [
      'Use flashlights instead of candles to prevent fire hazards.',
      'Unplug sensitive electronics and keep refrigerator doors closed.',
      'Use a battery-powered radio or Alterbook for official updates.',
    ],
    'Gas Leak': [
      'Do not flip light switches, use matches, or operate appliances.',
      'Evacuate everyone immediately and leave doors open.',
      'Call emergency services and your utility provider from a safe distance.',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final steps = _guides[_selected]!;

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Response Guide',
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
                itemCount: _guides.keys.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final name = _guides.keys.elementAt(index);
                  final isSelected = _selected == name;
                  return ChoiceChip(
                    label: Text(
                      name,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: AppColors.brandPrimary,
                    backgroundColor: AppColors.bgSurface,
                    onSelected: (_) => setState(() => _selected = name),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: AlterCard(
                child: ListView.separated(
                  itemCount: steps.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.brandIndigo.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: AppColors.brandSoftText,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            steps[index],
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
