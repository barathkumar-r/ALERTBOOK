import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class LearningLibraryScreen extends StatefulWidget {
  const LearningLibraryScreen({super.key});

  @override
  State<LearningLibraryScreen> createState() => _LearningLibraryScreenState();
}

class _LearningLibraryScreenState extends State<LearningLibraryScreen> {
  String _query = '';
  String _type = 'All';

  static const _types = ['All', 'Article', 'Guide', 'Resource'];
  static const _items = [
    (
      'Article',
      'Understanding Flash Flood Warnings vs. Watches',
      'Learn the key difference between a flood watch (be prepared) and a warning (take action now).',
      '3 min read',
    ),
    (
      'Guide',
      'How to Build a Family Communication Plan',
      'Step-by-step template for out-of-area contacts, meeting points, and school pickup plans.',
      '5 min read',
    ),
    (
      'Resource',
      'Community First-Aid & CPR Quick Reference',
      'Essential hands-only CPR steps and bleeding control basics for bystanders.',
      '4 min read',
    ),
    (
      'Article',
      'Wildfire Smoke & Indoor Air Quality',
      'Practical ways to create a clean-air room and choose the right N95 respirator.',
      '4 min read',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _items.where((item) {
      final matchesQuery = item.$2.toLowerCase().contains(_query.toLowerCase()) ||
          item.$3.toLowerCase().contains(_query.toLowerCase());
      final matchesType = _type == 'All' || item.$1 == _type;
      return matchesQuery && matchesType;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Learning Library',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              onChanged: (v) => setState(() => _query = v),
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search articles & guides...',
                hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                prefixIcon: const Icon(Icons.search, color: AppColors.textMuted, size: 20),
                filled: true,
                fillColor: AppColors.bgSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderSubtle),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _types.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final t = _types[index];
                  final selected = _type == t;
                  return ChoiceChip(
                    label: Text(
                      t,
                      style: TextStyle(
                        fontSize: 12,
                        color: selected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                    selected: selected,
                    selectedColor: AppColors.brandPrimary,
                    backgroundColor: AppColors.bgSurface,
                    onSelected: (_) => setState(() => _type = t),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AlterBadge(label: item.$1),
                            Text(item.$4, style: AppTypography.caption),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(item.$2, style: AppTypography.h3),
                        const SizedBox(height: 6),
                        Text(item.$3, style: AppTypography.caption),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
