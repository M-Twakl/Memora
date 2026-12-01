import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';

/// Top header card displaying patient avatar, demographics, medical IDs,
/// severe allergy alert border pill, and optional quick actions (patient view).
class PatientIdentityHeaderCard extends StatelessWidget {
  const PatientIdentityHeaderCard({
    super.key,
    required this.record,
    this.showQuickActions = true,
    this.onCallTap,
    this.onMessageTap,
    this.onNewVisitTap,
  });

  final PatientMedicalRecordModel record;
  final bool showQuickActions;
  final VoidCallback? onCallTap;
  final VoidCallback? onMessageTap;
  final VoidCallback? onNewVisitTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(54, 123, 234, 0.08),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        children: [
          // Patient Avatar (56x56 circular)
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primarySoft,
            ),
            child: ClipOval(
              child: record.avatarUrl != null && record.avatarUrl!.isNotEmpty
                  ? Image.network(
                      record.avatarUrl!,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildFallbackAvatar(),
                    )
                  : _buildFallbackAvatar(),
            ),
          ),
          const SizedBox(height: 8),

          // Full Name
          Text(
            record.patientName,
            style: AppTextStyles.medicalRecordPageTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),

          // Demographics / Medical IDs / Metadata
          Text(
            record.demographics,
            style: AppTextStyles.medicalRecordDetail,
            textAlign: TextAlign.center,
          ),
          Text(
            record.medicalIdentifiers,
            style: AppTextStyles.medicalRecordDetail,
            textAlign: TextAlign.center,
          ),
          Text(
            record.recordMetadata,
            style: AppTextStyles.medicalRecordDetail,
            textAlign: TextAlign.center,
          ),

          // Severe Allergy Alert
          if (record.severeAllergyTitle != null &&
              record.severeAllergyTitle!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.errorRed,
                  width: 1,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.severeAllergyTitle!,
                    style: AppTextStyles.medicalRecordDetail.copyWith(
                      color: AppColors.errorRed,
                    ),
                  ),
                  if (record.severeAllergyReaction != null &&
                      record.severeAllergyReaction!.isNotEmpty)
                    Text(
                      record.severeAllergyReaction!,
                      style: AppTextStyles.medicalRecordDetail.copyWith(
                        color: AppColors.errorRed,
                      ),
                    ),
                ],
              ),
            ),
          ],

          // Quick Actions Row (only visible in patient interactive view)
          if (showQuickActions) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 108,
                  child: _QuickActionButton(
                    label: AppStrings.callAction,
                    isPrimary: false,
                    onTap: onCallTap,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  flex: 108,
                  child: _QuickActionButton(
                    label: AppStrings.messageAction,
                    isPrimary: false,
                    onTap: onMessageTap,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  flex: 126,
                  child: _QuickActionButton(
                    label: AppStrings.newVisitAction,
                    isPrimary: true,
                    onTap: onNewVisitTap,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFallbackAvatar() {
    return Image.asset(
      record.avatarAssetPath,
      width: 56,
      height: 56,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(
          Icons.person_rounded,
          size: 28,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.label,
    required this.isPrimary,
    this.onTap,
  });

  final String label;
  final bool isPrimary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Material(
        color: isPrimary ? AppColors.primaryBlue : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
          side: isPrimary
              ? BorderSide.none
              : const BorderSide(color: AppColors.primaryBlue, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(40),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  label,
                  style: AppTextStyles.medicalRecordButtonLabel.copyWith(
                    color: isPrimary
                        ? const Color(0xFFFDFDFD)
                        : AppColors.primaryBlue,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
