import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import '../widgets/doctor_notes_card.dart';
import '../widgets/imaging_studies_card.dart';
import '../widgets/lab_results_card.dart';
import '../widgets/patient_identity_header_card.dart';
import '../widgets/record_chip_rows_card.dart';
import '../widgets/vitals_grid_card.dart';

/// Screen displaying the Patient Medical Record.
///
/// Supports both:
/// - **Patient View** (`isDoctorView: false`, Figma Frame `1:2797`): interactive view
///   with quick action pills (`Call`, `Message`, `New visit`) and `"Add"` section actions.
/// - **Doctor View** (`isDoctorView: true`, Figma Frame `1:2835`): limited, read-only
///   record view without quick actions or `"Add"` editing actions.
class PatientMedicalRecordView extends StatelessWidget {
  const PatientMedicalRecordView({
    super.key,
    this.record = PatientMedicalRecordModel.sample,
    this.isDoctorView = false,
    this.onBackTap,
    this.onCallTap,
    this.onMessageTap,
    this.onNewVisitTap,
    this.onSectionActionTap,
    this.onViewReportTap,
  });

  final PatientMedicalRecordModel record;
  final bool isDoctorView;
  final VoidCallback? onBackTap;
  final VoidCallback? onCallTap;
  final VoidCallback? onMessageTap;
  final VoidCallback? onNewVisitTap;
  final ValueChanged<String>? onSectionActionTap;
  final ValueChanged<ImagingStudyItem>? onViewReportTap;

  void _handleSectionAction(BuildContext context, String sectionTitle) {
    if (onSectionActionTap != null) {
      onSectionActionTap!(sectionTitle);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$sectionTitle details'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showReportSheet(BuildContext context, ImagingStudyItem study) {
    if (onViewReportTap != null) {
      onViewReportTap!(study);
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.scaffoldBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  study.title,
                  style: AppTextStyles.heading3.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textOnboardingDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${study.date} · ${study.summary}',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  study.reportDetails ?? study.summary,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 14,
                    color: AppColors.textOnboardingDark,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final addAction = isDoctorView ? null : AppStrings.addAction;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textOnboardingDark,
            size: 20,
          ),
          onPressed: onBackTap ?? () => Navigator.maybePop(context),
        ),
        title: Text(
          AppStrings.patientMedicalRecord,
          style: AppTextStyles.heading2.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textOnboardingDark,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: bottomInset + 24,
        ),
        children: [
          // Top Identity + Allergy Alert + Optional Quick Actions
          PatientIdentityHeaderCard(
            record: record,
            showQuickActions: !isDoctorView,
            onCallTap: onCallTap ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Calling doctor...'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
            onMessageTap: onMessageTap ??
                () {
                  context.push(AppRoutes.chats);
                },
            onNewVisitTap: onNewVisitTap ??
                () {
                  context.push(AppRoutes.findDoctor);
                },
          ),
          const SizedBox(height: 16),

          // 1. Latest Vitals
          VitalsGridCard(
            measuredDate: record.vitalsMeasuredDate,
            vitals: record.vitals,
            onSeeAllTap: () =>
                _handleSectionAction(context, AppStrings.latestVitals),
          ),
          const SizedBox(height: 16),

          // 2. Allergies
          RecordChipRowsCard(
            title: AppStrings.allergiesTitle,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () => _handleSectionAction(context, AppStrings.allergiesTitle)
                : null,
            items: record.allergies,
          ),
          const SizedBox(height: 16),

          // 3. Conditions & Diagnoses
          RecordChipRowsCard(
            title: AppStrings.conditionsAndDiagnoses,
            actionLabel: AppStrings.seeAll,
            onActionTap: () =>
                _handleSectionAction(context, AppStrings.conditionsAndDiagnoses),
            items: record.conditions,
          ),
          const SizedBox(height: 16),

          // 4. Current Medications
          RecordChipRowsCard(
            title: AppStrings.currentMedications,
            subtitle: record.medicationsSummary,
            actionLabel: AppStrings.seeAll,
            onActionTap: () =>
                _handleSectionAction(context, AppStrings.currentMedications),
            items: record.medications,
          ),
          const SizedBox(height: 16),

          // 5. Lab Results
          LabResultsCard(
            collectedDate: record.labsCollectedDate,
            results: record.labResults,
            onSeeAllTap: () =>
                _handleSectionAction(context, AppStrings.labResultsTitle),
          ),
          const SizedBox(height: 16),

          // 6. Imaging & Studies
          ImagingStudiesCard(
            studies: record.imagingStudies,
            onSeeAllTap: () =>
                _handleSectionAction(context, AppStrings.imagingAndStudies),
            onViewReportTap: (study) => _showReportSheet(context, study),
          ),
          const SizedBox(height: 16),

          // 7. Surgical History
          RecordChipRowsCard(
            title: AppStrings.surgicalHistory,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () =>
                    _handleSectionAction(context, AppStrings.surgicalHistory)
                : null,
            items: record.surgeries,
          ),
          const SizedBox(height: 16),

          // 8. Family & Hereditary History
          RecordChipRowsCard(
            title: AppStrings.familyAndHereditaryHistory,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () => _handleSectionAction(
                      context,
                      AppStrings.familyAndHereditaryHistory,
                    )
                : null,
            items: record.familyHistory,
          ),
          const SizedBox(height: 16),

          // 9. Visits & Hospitalizations
          RecordChipRowsCard(
            title: AppStrings.visitsAndHospitalizations,
            actionLabel: AppStrings.seeAll,
            onActionTap: () => _handleSectionAction(
              context,
              AppStrings.visitsAndHospitalizations,
            ),
            items: record.visits,
          ),
          const SizedBox(height: 16),

          // 10. Immunizations
          RecordChipRowsCard(
            title: AppStrings.immunizationsTitle,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () =>
                    _handleSectionAction(context, AppStrings.immunizationsTitle)
                : null,
            items: record.immunizations,
          ),
          const SizedBox(height: 16),

          // 11. Lifestyle
          RecordChipRowsCard(
            title: AppStrings.lifestyleTitle,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () => _handleSectionAction(context, AppStrings.lifestyleTitle)
                : null,
            items: record.lifestyle,
          ),
          const SizedBox(height: 16),

          // 12. Contacts & Insurance
          RecordChipRowsCard(
            title: AppStrings.contactsAndInsurance,
            actionLabel: addAction,
            onActionTap: addAction != null
                ? () => _handleSectionAction(
                      context,
                      AppStrings.contactsAndInsurance,
                    )
                : null,
            items: record.contactsAndInsurance,
          ),
          const SizedBox(height: 16),

          // 13. Doctor Notes
          DoctorNotesCard(
            authorAndDate: record.doctorNotesAuthorAndDate,
            notes: record.doctorNotes,
            onSeeAllTap: () =>
                _handleSectionAction(context, AppStrings.doctorNotesTitle),
          ),
        ],
      ),
    );
  }
}
