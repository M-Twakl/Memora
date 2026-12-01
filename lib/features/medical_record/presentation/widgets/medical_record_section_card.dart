import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';

/// Shared card container used by all sections of the Patient Medical Record screen.
class MedicalRecordSectionCard extends StatelessWidget {
  const MedicalRecordSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.actionLabel,
    this.onActionTap,
    this.subtitle,
  });

  final String title;
  final Widget child;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(54, 123, 234, 0.12),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 24),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.heading3.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textOnboardingDark,
                    ),
                  ),
                ),
                if (actionLabel != null && actionLabel!.isNotEmpty)
                  InkWell(
                    onTap: onActionTap,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 6,
                      ),
                      child: Text(
                        actionLabel!,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF0A128D),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              subtitle!,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12,
                color: AppColors.textOnboardingDark,
              ),
            ),
          ],
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

/// Pill-shaped status chip or lab flag badge matching Figma design tokens.
class MedicalRecordStatusChip extends StatelessWidget {
  const MedicalRecordStatusChip({
    super.key,
    required this.label,
    this.tone = MedicalRecordBadgeTone.neutralBlue,
  });

  final String label;
  final MedicalRecordBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final isCritical = tone == MedicalRecordBadgeTone.criticalRed;
    final backgroundColor =
        isCritical ? AppColors.errorRed : const Color(0xFFEAF4FF);
    final textColor =
        isCritical ? const Color(0xFFFEFEFE) : const Color(0xFF0A128D);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: textColor,
          height: 1.2,
        ),
      ),
    );
  }
}

/// Thin 1px horizontal divider separating rows inside medical record cards.
class MedicalRecordDivider extends StatelessWidget {
  const MedicalRecordDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      width: double.infinity,
      color: AppColors.inputBorder,
    );
  }
}
