import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color bgCanvas = Color(0xFF020617); // slate-950
  static const Color bgSurface = Color(0xFF0F172A); // slate-900
  static const Color bgElevated = Color(0xFF1E293B); // slate-800

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFE2E8F0); // slate-200
  static const Color textMuted = Color(0xFF94A3B8); // slate-400

  static const Color brandPrimary = Color(0xFF4F46E5); // indigo-600
  static const Color brandIndigo = Color(0xFF6366F1); // indigo-500
  static const Color brandViolet = Color(0xFF7C3AED); // violet-600
  static const Color brandSoftText = Color(0xFFA5B4FC); // indigo-300

  static const Color borderSubtle = Color(0xFF1E293B); // slate-800
  static const Color borderStrong = Color(0xFF334155); // slate-700
}

class AppTypography {
  AppTypography._();

  static const TextStyle h1 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.8,
  );

  static const TextStyle h2 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static const TextStyle h3 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle body = TextStyle(
    color: AppColors.textMuted,
    fontSize: 16,
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
}

class AppSpacing {
  AppSpacing._();

  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}
