import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

/// Floating animated bottom navigation bar with animated pill expansion & transition.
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isSelected = index == currentIndex;
            final item = items[index];

            return InkWell(
              onTap: () => onTap(index),
              borderRadius: BorderRadius.circular(20),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubic,
                padding: EdgeInsets.symmetric(
                  horizontal: isSelected ? 14 : 10,
                  vertical: isSelected ? 8 : 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primarySoft : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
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
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                    ClipRect(
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOutCubic,
                        child: SizedBox(
                          width: isSelected ? null : 0,
                          child: isSelected
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    item.label,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
