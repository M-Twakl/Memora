import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/map_doctor_item.dart';

/// Interactive doctor map pin marker with doctor photo and selection state.
class DoctorMapPin extends StatelessWidget {
  const DoctorMapPin({
    super.key,
    required this.doctor,
    required this.isSelected,
    required this.onTap,
  });

  final MapDoctorItem doctor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: isSelected ? 1.18 : 1.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        child: SizedBox(
          width: 44,
          height: 60,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // Pin shadow when selected
              if (isSelected)
                Positioned(
                  bottom: 0,
                  child: Container(
                    width: 20,
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              // Pin vector marker
              SvgPicture.asset(
                AppAssets.icDoctorPin,
                width: 40,
                height: 56,
                colorFilter: isSelected
                    ? const ColorFilter.mode(
                        AppColors.primaryDark,
                        BlendMode.srcIn,
                      )
                    : null,
              ),
              // Doctor circular photo inside pin top circle
              Positioned(
                top: 4,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppColors.accent : Colors.white,
                      width: 1.5,
                    ),
                  ),
                  child: ClipOval(
                    child: _buildAvatar(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (doctor.assetImagePath != null) {
      return Image.asset(
        doctor.assetImagePath!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildFallback(),
      );
    }
    return _buildFallback();
  }

  Widget _buildFallback() {
    return Container(
      color: AppColors.primarySoft,
      alignment: Alignment.center,
      child: Text(
        doctor.name.isNotEmpty ? doctor.name[0] : 'D',
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
