import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';

/// Navigation item definition.
class NavigationTabItem {
  const NavigationTabItem({
    required this.iconPath,
    required this.label,
    this.badgeCount = 0,
  });

  final String iconPath;
  final String label;
  final int badgeCount;
}

/// Floating animated bottom navigation bar built with GoogleNavBar (GNav).
/// Matches Figma Frame 1:2578 / 1:2868 with rounded pill styling and drop shadow.
class AnimatedBottomNavigationBar extends StatelessWidget {
  const AnimatedBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<NavigationTabItem> items = [
    NavigationTabItem(
      iconPath: AppAssets.icNavHome,
      label: AppStrings.navHome,
    ),
    NavigationTabItem(
      iconPath: AppAssets.icNavDoctor,
      label: AppStrings.findDoctor,
    ),
    NavigationTabItem(
      iconPath: AppAssets.icNavChat,
      label: AppStrings.navChat,
      badgeCount: 1,
    ),
    NavigationTabItem(
      iconPath: AppAssets.icNavDonation,
      label: AppStrings.navDonation,
    ),
    NavigationTabItem(
      iconPath: AppAssets.icNavProfile,
      label: AppStrings.navProfile,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: GNav(
        selectedIndex: currentIndex,
        onTabChange: onTap,
        haptic: true,
        tabBackgroundColor: AppColors.primarySoft,
        activeColor: AppColors.primary,
        color: AppColors.textSecondary,
        tabBorderRadius: 20,
        gap: 6,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOutCubic,
        textStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
        tabs: List.generate(items.length, (index) {
          final isSelected = index == currentIndex;
          final item = items[index];

          return GButton(
            icon: Icons.circle, // Required by GButton API, overridden by leading
            text: item.label,
            leading: Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset(
                  item.iconPath,
                  width: 22,
                  height: 22,
                  colorFilter: ColorFilter.mode(
                    isSelected ? AppColors.primary : AppColors.textSecondary,
                    BlendMode.srcIn,
                  ),
                ),
                if (!isSelected && item.badgeCount > 0)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
