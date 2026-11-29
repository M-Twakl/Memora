import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/models/doctor_card_item.dart';
import 'doctor_card.dart';

/// Reusable horizontal doctors carousel with section header and "See all" action.
class DoctorHorizontalListSection extends StatelessWidget {
  const DoctorHorizontalListSection({
    super.key,
    required this.title,
    required this.doctors,
    this.onSeeAll,
    this.onDoctorSelected,
    this.onDoctorChat,
  });

  final String title;
  final List<DoctorCardItem> doctors;
  final VoidCallback? onSeeAll;
  final ValueChanged<DoctorCardItem>? onDoctorSelected;
  final ValueChanged<DoctorCardItem>? onDoctorChat;

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: onSeeAll,
                child: const Text(
                  AppStrings.seeAll,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Horizontal List
        SizedBox(
          height: 208,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: doctors.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final doctor = doctors[index];
              return DoctorCard(
                doctor: doctor,
                onViewProfile: onDoctorSelected != null
                    ? () => onDoctorSelected!(doctor)
                    : null,
                onChat:
                    onDoctorChat != null ? () => onDoctorChat!(doctor) : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
