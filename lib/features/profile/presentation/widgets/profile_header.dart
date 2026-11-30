import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header in profile screen displaying user avatar and full name.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    this.userName = AppStrings.defaultProfileUserName,
    this.avatarUrl,
    this.assetImagePath = AppAssets.doctorSarahProfile,
    this.onAvatarTap,
  });

  final String userName;
  final String? avatarUrl;
  final String? assetImagePath;
  final VoidCallback? onAvatarTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onAvatarTap,
          child: Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primarySoft,
            ),
            child: ClipOval(
              child: avatarUrl != null && avatarUrl!.isNotEmpty
                  ? Image.network(
                      avatarUrl!,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildFallbackImage(),
                    )
                  : _buildFallbackImage(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          userName,
          style: AppTextStyles.heading2.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF101010),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildFallbackImage() {
    return Image.asset(
      assetImagePath ?? AppAssets.doctorSarahProfile,
      width: 100,
      height: 100,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(
          Icons.person_rounded,
          size: 48,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
