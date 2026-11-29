import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/theme/app_colors.dart';

/// Pill-shaped age / date of birth input field matching Figma Frames 91:2642 & 91:2958.
class QaAgeInputField extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final String hintText;
  final bool showUnit;

  const QaAgeInputField({
    super.key,
    required this.controller,
    this.errorText,
    this.onChanged,
    this.hintText = AppStrings.ageNumberHint,
    this.showUnit = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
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
                fontWeight: FontWeight.w300,
                color: AppColors.inputHint,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 18.0,
              ),
              suffixIcon: showUnit
                  ? Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        widthFactor: 1.0,
                        child: Text(
                          AppStrings.yearsUnit,
                          style: GoogleFonts.alexandria(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    )
                  : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: hasError ? AppColors.errorRed : AppColors.primaryBlue,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: hasError ? AppColors.errorRed : AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              errorText!,
              style: GoogleFonts.alexandria(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.errorRed,
                height: 1.33,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
