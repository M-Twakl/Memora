import 'package:flutter/material.dart';

/// Centralized application color palette extracted directly from design system.
abstract class AppColors {
  // Brand Colors
  static const Color primaryBlue = Color(0xFF047DF2);
  static const Color primary = primaryBlue;
  static const Color primaryDark = Color(0xFF0347C4);
  static const Color primarySoft = Color(0xFFE5F2FE);
  static const Color darkBlue = Color(0xFF0347C4);
  static const Color lightBlue = Color(0xFF81BEF9);
  static const Color accentPink = Color(0xFFD20B68);
  static const Color accent = primaryBlue;
  static const Color warning = Color(0xFFFFB800);

  // Backgrounds & Surface
  static const Color splashBackground = Color(0xFFFEFEFE);
  static const Color scaffoldBackground = Color(0xFFFEFEFE);
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Neutral & Text Palette
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // Onboarding Specific Palette
  static const Color textOnboardingDark = Color(0xFF00000E);
  static const Color textSkip = Color(0x8000000E);
  static const Color dotInactive = Color(0xFFB0B2B2);
  static const Color dotActive = Color(0xFF047DF2);

  // Borders & Dividers
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Auth Form Palette
  static const Color inputBorder = Color(0xFFD9D9D9);
  static const Color inputHint = Color(0xFFB0B2B2);
  static const Color inputIcon = Color(0xFFB0B2B2);
  static const Color socialButtonBackground = Color(0xFFFBFBFB);
  static const Color dividerLine = Color(0xFFB0B2B2);

  // Auth Notices & States (Figma Frames 1:908 & 1:954 & 1:1126)
  static const Color errorRed = Color(0xFFD22B2B);
  static const Color error = errorRed;
  static const Color errorBackground = Color(0xFFFFF4F3);
  static const Color infoBackground = Color(0xFFEFF8FF);
  static const Color submittingText = Color(0xFF828282);
  static const Color disabledButton = Color(0xFFD9D9D9);

  // Upload & Records Palette (Figma Frames 91:3103, 91:2849, 91:3051)
  static const Color uploadIconBg = Color(0xFFE5F2FE); // Frame 144 fill #00a2ff at opacity or #E5F2FE
  static const Color uploadCardBorder = Color(0xFFB0B2B2);
  static const Color successGreenBg = Color(0xFFB3F1AE);
  static const Color successGreen = Color(0xFF2BC520);
  static const Color progressBarBg = Color(0xFFD9D9D9);
}
