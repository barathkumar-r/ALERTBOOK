import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class _DirectoryContact {
  _DirectoryContact({
    required this.name,
    required this.number,
    required this.category,
    required this.verified,
    this.saved = false,
  });

  final String name;
  final String number;
  final String category;
  final bool verified;
  bool saved;
}

class EmergencyDirectoryScreen extends StatefulWidget {
  const EmergencyDirectoryScreen({super.key});

  @override
  State<EmergencyDirectoryScreen> createState() => _EmergencyDirectoryScreenState();
}

class _EmergencyDirectoryScreenState extends State<EmergencyDirectoryScreen> {
  final _contacts = <_DirectoryContact>[
    _DirectoryContact(name: 'Emergency Services', number: '911', category: 'Medical & Police', verified: true, saved: true),
    _DirectoryContact(name: 'Crisis Support Line', number: '988', category: 'Mental Health', verified: true, saved: true),
    _DirectoryContact(name: 'Poison Control', number: '1-800-222-1222', category: 'Medical & Police', verified: true),
    _DirectoryContact(name: 'Local Disaster Relief', number: '+1 (555) 019-2040', category: 'Disaster Relief', verified: true),
  ];

  String _query = '';
  String _category = 'All';

  static const _categories = ['All', 'Saved', 'Medical & Police', 'Mental Health', 'Disaster Relief'];

  @override
  Widget build(BuildContext context) {
    final filtered = _contacts.where((c) {
      final matchesQuery = c.name.toLowerCase().contains(_query.toLowerCase()) ||
          c.number.toLowerCase().contains(_query.toLowerCase());
      final matchesCat = _category == 'All' ||
          (_category == 'Saved' ? c.saved : c.category == _category);
      return matchesQuery && matchesCat;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Emergency Directory',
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
                hintText: 'Search contacts or numbers...',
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
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final selected = _category == cat;
                  return ChoiceChip(
                    label: Text(cat, style: TextStyle(fontSize: 12, color: selected ? Colors.white : AppColors.textSecondary)),
                    selected: selected,
                    selectedColor: AppColors.brandPrimary,
                    backgroundColor: AppColors.bgSurface,
                    onSelected: (_) => setState(() => _category = cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final c = filtered[index];
                  return AlterCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AlterBadge(label: c.verified ? 'Verified' : 'Personal'),
                              const SizedBox(height: 8),
                              Text(c.name, style: AppTypography.h3),
                              const SizedBox(height: 2),
                              Text('${c.category} · ${c.number}', style: AppTypography.caption),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => c.saved = !c.saved),
                          icon: Icon(
                            c.saved ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: c.saved ? AppColors.brandSoftText : AppColors.textMuted,
                          ),
                        ),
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
