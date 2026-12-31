import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class ProgressTrackerScreen extends StatefulWidget {
  const ProgressTrackerScreen({super.key});

  @override
  State<ProgressTrackerScreen> createState() => _ProgressTrackerScreenState();
}

class _ProgressTrackerScreenState extends State<ProgressTrackerScreen> {
  final Set<String> _completed = {'Floods Identification'};
  final int _quizScore = 3;

  static const _lessons = [
    'Floods Identification',
    'Earthquakes Identification',
    'Cyclones Identification',
    'Fires Identification',
    '72-Hour Preparedness Plan',
  ];

  @override
  Widget build(BuildContext context) {
    final progress = _completed.length / _lessons.length;

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Learning Progress',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: AlterCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Completed: ${_completed.length}/${_lessons.length}',
                    style: AppTypography.h3,
                  ),
                  AlterBadge(label: 'Quiz: $_quizScore/4'),
                ],
              ),
              const SizedBox(height: 12),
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
                child: ListView.separated(
                  itemCount: _lessons.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final lesson = _lessons[index];
                    final isDone = _completed.contains(lesson);
                    return CheckboxListTile(
                      value: isDone,
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            _completed.add(lesson);
                          } else {
                            _completed.remove(lesson);
                          }
                        });
                      },
                      activeColor: AppColors.brandPrimary,
                      title: Text(
                        lesson,
                        style: TextStyle(
                          color: isDone ? AppColors.textPrimary : AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
