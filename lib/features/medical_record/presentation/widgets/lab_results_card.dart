import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import 'medical_record_section_card.dart';

/// Displays laboratory results with status flags, reference ranges, and dates.
class LabResultsCard extends StatelessWidget {
  const LabResultsCard({
    super.key,
    required this.collectedDate,
    required this.results,
    this.onSeeAllTap,
  });

  final String collectedDate;
  final List<LabResultItem> results;
  final VoidCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return MedicalRecordSectionCard(
      title: AppStrings.labResultsTitle,
      actionLabel: AppStrings.seeAll,
      onActionTap: onSeeAllTap,
      subtitle: collectedDate,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < results.length; i++) ...[
            if (i > 0) const MedicalRecordDivider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          results[i].testName,
                          style: AppTextStyles.medicalRecordRowTitle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      MedicalRecordStatusChip(
                        label: results[i].flagLabel,
                        tone: results[i].flagTone,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    results[i].value,
                    style: AppTextStyles.medicalRecordLabValue,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    results[i].referenceRange,
                    style: AppTextStyles.medicalRecordDetail,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    results[i].testDate,
                    style: AppTextStyles.medicalRecordDetail,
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
