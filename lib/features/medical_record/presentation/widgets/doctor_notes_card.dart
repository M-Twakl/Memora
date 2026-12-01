import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import 'medical_record_section_card.dart';

/// Displays clinical assessment and plan notes written by the treating doctor.
class DoctorNotesCard extends StatelessWidget {
  const DoctorNotesCard({
    super.key,
    required this.authorAndDate,
    required this.notes,
    this.onSeeAllTap,
  });

  final String authorAndDate;
  final List<DoctorNoteItem> notes;
  final VoidCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return MedicalRecordSectionCard(
      title: AppStrings.doctorNotesTitle,
      actionLabel: AppStrings.seeAll,
      onActionTap: onSeeAllTap,
      subtitle: authorAndDate,
      child: Column(
        children: [
          for (int i = 0; i < notes.length; i++) ...[
            if (i > 0) const MedicalRecordDivider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notes[i].heading,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF0A128D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notes[i].content,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textOnboardingDark,
                      height: 1.45,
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
