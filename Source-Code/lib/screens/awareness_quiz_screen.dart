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
  final List<int> _answers = [];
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
      'Dropping under sturdy furniture protects you from falling debris; elevators may fail.',
    ),
    (
      'How much drinking water should you store per person per day in a 72-hour kit?',
      ['1 cup', '1 gallon', '5 gallons'],
      1,
      '1 gallon per person per day covers drinking and basic sanitation needs.',
    ),
    (
      'What should you do if you smell a gas leak inside your home?',
      [
        'Turn on a light to inspect the stove',
        'Evacuate immediately without flipping switches and call from outside',
        'Close all windows and wait',
      ],
      1,
      'Electrical switches can create sparks that ignite leaking gas.',
    ),
    (
      'During a flash flood, what should you do if you encounter a flooded road?',
      [
        'Drive through slowly',
        'Turn around and move to higher ground',
        'Walk across to test the depth',
      ],
      1,
      'Just 6 inches of moving water can knock a person down, and 12 inches can carry away a vehicle.',
    ),
  ];

  void _next() {
    if (_selected == null) return;
    _answers.add(_selected!);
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
      _answers.clear();
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _questions[_index];
    final progress = _finished
        ? 1.0
        : (_index + (_selected != null ? 1 : 0)) / _questions.length;
    final score = List.generate(_answers.length, (i) => _answers[i] == _questions[i].$3)
        .where((match) => match)
        .length;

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.bgElevated,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.brandIndigo),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: AlterCard(
                  padding: const EdgeInsets.all(20),
                  child: _finished
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: AlterBadge(
                                label: 'Quiz Results · ${(score / _questions.length * 100).round()}%',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'You scored $score out of ${_questions.length}',
                              style: AppTypography.h2,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ...List.generate(_questions.length, (i) {
                              final item = _questions[i];
                              final isCorrect = _answers[i] == item.$3;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: (isCorrect ? Colors.green : Colors.red).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: (isCorrect ? Colors.green : Colors.red).withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${i + 1}. ${item.$1}',
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      isCorrect
                                          ? '✓ Correct'
                                          : '✗ Correct answer: ${item.$2[item.$3]}',
                                      style: TextStyle(
                                        color: isCorrect ? const Color(0xFF86EFAC) : const Color(0xFFFCA5A5),
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(item.$4, style: AppTypography.caption),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 10),
                            AlterButton(label: 'Retry Quiz', onPressed: _restart),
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
                                  ? 'View Results'
                                  : 'Next Question',
                              onPressed: _selected == null ? () {} : _next,
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
