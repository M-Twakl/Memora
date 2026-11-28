import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/theme/app_colors.dart';

/// Pill-shaped text input field matching Figma Frame 1:1506 & 1:1479 ("If yes, please specify").
class QaSpecifyInputField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final String hintText;

  const QaSpecifyInputField({
    super.key,
    required this.controller,
    this.onChanged,
    this.enabled = true,
    this.hintText = AppStrings.specifyPlaceholder,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 53.0,
      child: TextField(
        controller: controller,
        enabled: enabled,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: onChanged,
        style: GoogleFonts.alexandria(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textOnboardingDark,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.submittingText,
          ),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 14.0,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40.0),
            borderSide: const BorderSide(
              color: AppColors.primaryBlue,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40.0),
            borderSide: const BorderSide(
              color: AppColors.primaryBlue,
              width: 2.0,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40.0),
            borderSide: BorderSide(
              color: AppColors.primaryBlue.withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
