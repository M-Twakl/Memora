import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/theme/app_colors.dart';

/// Top header for Patient Q&A flow matching Figma Frame 1:1257.
/// Displays "A few quick questions" and emergency assistance subtitle.
class PatientQaHeader extends StatelessWidget {
  const PatientQaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.qaMainTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textOnboardingDark,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.qaMainSubtitle,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
