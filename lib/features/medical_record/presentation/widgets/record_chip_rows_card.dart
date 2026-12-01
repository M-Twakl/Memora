import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import 'medical_record_section_card.dart';

/// Shared section card rendering a divider-separated list of [RecordChipRowItem]s.
/// Reused across Allergies, Conditions, Medications, Surgeries, Family, Visits,
/// Immunizations, Lifestyle, and Contacts & Insurance sections.
class RecordChipRowsCard extends StatelessWidget {
  const RecordChipRowsCard({
    super.key,
    required this.title,
    required this.items,
    this.subtitle,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final List<RecordChipRowItem> items;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return MedicalRecordSectionCard(
      title: title,
      subtitle: subtitle,
      actionLabel: actionLabel,
      onActionTap: onActionTap,
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const MedicalRecordDivider(),
            _RecordRowTile(item: items[i]),
          ],
        ],
      ),
    );
  }
}

class _RecordRowTile extends StatelessWidget {
  const _RecordRowTile({required this.item});

  final RecordChipRowItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textOnboardingDark,
                  ),
                ),
              ),
              if (item.statusLabel != null && item.statusLabel!.isNotEmpty) ...[
                const SizedBox(width: 8),
                MedicalRecordStatusChip(
                  label: item.statusLabel!,
                  tone: item.statusTone,
                ),
              ],
            ],
          ),
          for (final detail in item.details) ...[
            const SizedBox(height: 4),
            Text(
              detail,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12,
                color: AppColors.textOnboardingDark,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
