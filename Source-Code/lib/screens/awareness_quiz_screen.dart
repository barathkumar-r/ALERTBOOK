import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class AwarenessQuizScreen extends StatefulWidget {
  const AwarenessQuizScreen({super.key});

  @override
  State<AwarenessQuizScreen> createState() => _AwarenessQuizScreenState();
}

class _AwarenessQuizScreenState extends State<AwarenessQuizScreen> {
  int _index = 0;
  int? _selected;
  int _score = 0;
  bool _finished = false;

  static const _questions = [
    (
      'What is the safest immediate action during an earthquake if you are indoors?',
      [
        'Run outside immediately using the elevator',
        'Drop, Cover, and Hold On under sturdy furniture',
        'Stand next to a large glass window',
      ],
      1,
    ),
    (
      'How much drinking water should you store per person per day in a 72-hour kit?',
      ['1 cup', '1 gallon', '5 gallons'],
      1,
    ),
    (
      'What should you do if you smell a gas leak inside your home?',
      [
        'Turn on a light to inspect the stove',
        'Evacuate immediately without flipping switches and call from outside',
        'Close all windows and wait',
      ],
      1,
    ),
    (
      'During a flash flood, what should you do if you encounter a flooded road?',
      [
        'Drive through slowly',
        'Turn around and move to higher ground',
        'Walk across to test the depth',
      ],
      1,
    ),
  ];

  void _next() {
    if (_selected == _questions[_index].$3) {
      _score++;
    }
    setState(() {
      if (_index + 1 < _questions.length) {
        _index++;
        _selected = null;
      } else {
        _finished = true;
      }
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selected = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _questions[_index];

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Disaster & Safety Quiz',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: AlterCard(
          padding: const EdgeInsets.all(20),
          child: _finished
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AlterBadge(label: 'Quiz Complete'),
                    const SizedBox(height: 16),
                    Text(
                      'You scored $_score out of ${_questions.length}',
                      style: AppTypography.h2,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Review the preparedness and response guides anytime to stay ready.',
                      style: AppTypography.caption,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    AlterButton(label: 'Retake Quiz', onPressed: _restart),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AlterBadge(label: 'Question ${_index + 1} of ${_questions.length}'),
                    const SizedBox(height: 14),
                    Text(current.$1, style: AppTypography.h3),
                    const SizedBox(height: 16),
                    ...List.generate(current.$2.length, (optIdx) {
                      final isSelected = _selected == optIdx;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          onTap: () => setState(() => _selected = optIdx),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.brandIndigo.withValues(alpha: 0.15)
                                  : AppColors.bgCanvas,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.brandIndigo
                                    : AppColors.borderSubtle,
                              ),
                            ),
                            child: Text(
                              current.$2[optIdx],
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 10),
                    AlterButton(
                      label: _index + 1 == _questions.length
                          ? 'Finish Quiz'
                          : 'Next Question',
                      onPressed: _selected == null ? () {} : _next,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
