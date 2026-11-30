import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/profile_menu_item.dart';

/// Single interactive row tile for a profile menu item.
class ProfileMenuItemTile extends StatelessWidget {
  const ProfileMenuItemTile({
    super.key,
    required this.item,
  });

  final ProfileMenuItem item;

  @override
  Widget build(BuildContext context) {
    final itemColor =
        item.isDestructive ? AppColors.errorRed : AppColors.textOnboardingDark;
    final iconColor =
        item.isDestructive ? AppColors.errorRed : AppColors.primary;
    final chevronColor =
        item.isDestructive ? AppColors.errorRed : AppColors.dotInactive;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          constraints: const BoxConstraints(minHeight: 45),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            children: [
              SvgPicture.asset(
                item.iconAsset,
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  item.title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: itemColor,
                  ),
                ),
              ),
              if (item.trailing != null)
                item.trailing!
              else
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: chevronColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
