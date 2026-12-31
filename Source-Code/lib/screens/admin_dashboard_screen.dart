import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  String _activeTab = 'Users';
  final _tabs = const ['Users', 'Contacts', 'Lessons', 'Quizzes'];

  final _users = ['@admin · admin@alterbook.app', '@alex_dev · alex@example.com'];
  final _contacts = ['911 · Emergency Services', '988 · Crisis Support'];
  final _lessons = ['Floods Identification', 'Earthquakes Identification'];
  final _quizzes = ['Earthquake Drop/Cover/Hold', '72-Hour Water Storage'];

  List<String> get _currentList {
    switch (_activeTab) {
      case 'Contacts':
        return _contacts;
      case 'Lessons':
        return _lessons;
      case 'Quizzes':
        return _quizzes;
      default:
        return _users;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _currentList;

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Admin Management',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Expanded(
                  child: AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Registered Users', style: AppTypography.caption),
                        SizedBox(height: 4),
                        Text('2', style: AppTypography.h2),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Directory Records', style: AppTypography.caption),
                        SizedBox(height: 4),
                        Text(
                          '4',
                          style: TextStyle(
                            color: AppColors.brandSoftText,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _tabs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final tab = _tabs[index];
                  final selected = _activeTab == tab;
                  return ChoiceChip(
                    label: Text(
                      tab,
                      style: TextStyle(
                        fontSize: 12,
                        color: selected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                    selected: selected,
                    selectedColor: AppColors.brandPrimary,
                    backgroundColor: AppColors.bgSurface,
                    onSelected: (_) => setState(() => _activeTab = tab),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: AlterCard(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(color: AppColors.borderSubtle),
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        items[index],
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Color(0xFFFCA5A5), size: 20),
                        onPressed: () => setState(() => items.removeAt(index)),
                      ),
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
