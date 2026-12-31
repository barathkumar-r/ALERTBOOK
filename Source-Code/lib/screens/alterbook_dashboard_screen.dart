import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';
import 'admin_dashboard_screen.dart';
import 'awareness_quiz_screen.dart';
import 'awareness_screen.dart';
import 'disaster_examples_screen.dart';
import 'disaster_lessons_screen.dart';
import 'emergency_directory_screen.dart';
import 'emergency_kit_screen.dart';
import 'help_center_screen.dart';
import 'learning_library_screen.dart';
import 'pdf_resources_screen.dart';
import 'preparedness_guide_screen.dart';
import 'progress_tracker_screen.dart';
import 'reporting_guide_screen.dart';
import 'response_guide_screen.dart';
import 'safety_instructions_screen.dart';
import 'verified_guidelines_screen.dart';

class AlterbookDashboardScreen extends StatelessWidget {
  const AlterbookDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  final Map<String, dynamic> user;
  final VoidCallback onLogout;

  static const _emergencyContacts = [
    ('Emergency Services', '911', 'Police · Fire · Medical'),
    ('Crisis Support Line', '988', '24/7 Mental Health Support'),
    ('Local Security', '+1 (555) 014-8900', '24/7 Dispatch'),
  ];

  static const _safetyTopics = [
    (
      'Account & Privacy Checkup',
      'Privacy',
      'Review active sessions, circle permissions, and two-step verification.',
    ),
    (
      'Location Sharing Controls',
      'Safety',
      'Share live check-ins only with trusted circles for a set duration.',
    ),
    (
      'Harassment & Block Tools',
      'Community',
      'Mute keywords, restrict replies, and report unsafe behavior.',
    ),
  ];

  static const _quickActions = [
    (Icons.check_circle_outline, 'Share Check-In', 'Notify trusted circle'),
    (Icons.edit_note_rounded, 'New Post', 'Publish to your feed'),
    (Icons.warning_amber_rounded, 'Safety Alert', 'Ping emergency contacts'),
    (Icons.group_outlined, 'Manage Circles', 'Update circle access'),
  ];

  void _showActionSnack(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Action triggered: $label'),
        backgroundColor: AppColors.brandPrimary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final username = user['username'] ?? 'member';

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.bgCanvas,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Alterbook Dashboard',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'Signed in as @$username',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Admin Overview',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
              );
            },
            icon: const Icon(Icons.admin_panel_settings_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'PDF Safety Guides',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PdfResourcesScreen()),
              );
            },
            icon: const Icon(Icons.picture_as_pdf_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Learning Progress',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProgressTrackerScreen()),
              );
            },
            icon: const Icon(Icons.insights_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Learning Library',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LearningLibraryScreen()),
              );
            },
            icon: const Icon(Icons.local_library_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Learning Library',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LearningLibraryScreen()),
              );
            },
            icon: const Icon(Icons.local_library_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Help Center',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
              );
            },
            icon: const Icon(Icons.support_agent_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Reporting Guide',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ReportingGuideScreen()),
              );
            },
            icon: const Icon(Icons.campaign_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Verified Guidelines',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const VerifiedGuidelinesScreen()),
              );
            },
            icon: const Icon(Icons.verified_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Disaster & Safety Quiz',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AwarenessQuizScreen()),
              );
            },
            icon: const Icon(Icons.quiz_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Emergency Kit Guide',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EmergencyKitScreen()),
              );
            },
            icon: const Icon(Icons.backpack_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Response Guide',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ResponseGuideScreen()),
              );
            },
            icon: const Icon(Icons.medical_services_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Emergency Scenarios',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const DisasterExamplesScreen()),
              );
            },
            icon: const Icon(Icons.play_lesson_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Safety Instructions',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SafetyInstructionsScreen()),
              );
            },
            icon: const Icon(Icons.health_and_safety_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Preparedness Guide',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PreparednessGuideScreen()),
              );
            },
            icon: const Icon(Icons.checklist_rounded, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Emergency Directory',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EmergencyDirectoryScreen()),
              );
            },
            icon: const Icon(Icons.contact_phone_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Disaster Identification',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const DisasterLessonsScreen()),
              );
            },
            icon: const Icon(Icons.menu_book_outlined, color: AppColors.brandSoftText),
          ),
          IconButton(
            tooltip: 'Awareness & Preparedness',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AwarenessScreen()),
              );
            },
            icon: const Icon(Icons.shield_outlined, color: AppColors.brandSoftText),
          ),
          TextButton(
            onPressed: onLogout,
            child: const Text('Log out', style: TextStyle(color: AppColors.brandSoftText)),
          ),
        ],
      ),
      body: ResponsiveScaffoldBody(
        child: ListView(
          children: [
            const Text('Quick Actions', style: AppTypography.h3),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: _quickActions.map((item) {
                return InkWell(
                  onTap: () => _showActionSnack(context, item.$2),
                  borderRadius: BorderRadius.circular(16),
                  child: AlterCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AlterIconBox(icon: item.$1, size: 18),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$2,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(item.$3, style: AppTypography.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text('Emergency Contacts', style: AppTypography.h3),
            const SizedBox(height: 12),
            ..._emergencyContacts.map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AlterCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.$1, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text(c.$3, style: AppTypography.caption),
                            ],
                          ),
                        ),
                        Text(
                          c.$2,
                          style: const TextStyle(
                            color: AppColors.brandSoftText,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 16),
            const Text('Safety Topics', style: AppTypography.h3),
            const SizedBox(height: 12),
            ..._safetyTopics.map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AlterCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AlterBadge(label: t.$2),
                        const SizedBox(height: 10),
                        Text(t.$1, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(t.$3, style: AppTypography.caption),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
