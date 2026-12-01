import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import 'medical_record_section_card.dart';

/// Displays imaging and diagnostic studies with an interactive 'View report' link.
class ImagingStudiesCard extends StatelessWidget {
  const ImagingStudiesCard({
    super.key,
    required this.studies,
    this.onSeeAllTap,
    this.onViewReportTap,
  });

  final List<ImagingStudyItem> studies;
  final VoidCallback? onSeeAllTap;
  final ValueChanged<ImagingStudyItem>? onViewReportTap;

  @override
  Widget build(BuildContext context) {
    return MedicalRecordSectionCard(
      title: AppStrings.imagingAndStudies,
      actionLabel: AppStrings.seeAll,
      onActionTap: onSeeAllTap,
      child: Column(
        children: [
          for (int i = 0; i < studies.length; i++) ...[
            if (i > 0) const MedicalRecordDivider(),
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    studies[i].title,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textOnboardingDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    studies[i].date,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: 12,
                      color: AppColors.textOnboardingDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    studies[i].summary,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: 12,
                      color: AppColors.textOnboardingDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => onViewReportTap?.call(studies[i]),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        AppStrings.viewReportAction,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF0A128D),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
