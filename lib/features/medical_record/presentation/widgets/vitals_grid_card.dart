import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/patient_medical_record_model.dart';
import 'medical_record_section_card.dart';

/// Displays the 2-column grid of latest vital sign measurements.
class VitalsGridCard extends StatelessWidget {
  const VitalsGridCard({
    super.key,
    required this.measuredDate,
    required this.vitals,
    this.onSeeAllTap,
  });

  final String measuredDate;
  final List<VitalMetricItem> vitals;
  final VoidCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    final pairs = <List<VitalMetricItem>>[];
    for (int i = 0; i < vitals.length; i += 2) {
      pairs.add(vitals.sublist(i, (i + 2).clamp(0, vitals.length)));
    }

    return MedicalRecordSectionCard(
      title: AppStrings.latestVitals,
      actionLabel: AppStrings.seeAll,
      onActionTap: onSeeAllTap,
      subtitle: measuredDate,
      child: Column(
        children: [
          for (int i = 0; i < pairs.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _VitalTile(item: pairs[i][0])),
                const SizedBox(width: 8),
                Expanded(
                  child: pairs[i].length > 1
                      ? _VitalTile(item: pairs[i][1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _VitalTile extends StatelessWidget {
  const _VitalTile({required this.item});

  final VitalMetricItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4FF),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 12,
              color: AppColors.textOnboardingDark,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  item.value,
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textOnboardingDark,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  item.unit,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: 12,
                    color: AppColors.textOnboardingDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
