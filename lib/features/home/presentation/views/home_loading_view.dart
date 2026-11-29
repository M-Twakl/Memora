import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/models/user_profile_header.dart';
import '../widgets/home_bottom_navigation_bar.dart';
import '../widgets/home_header_section.dart';
import '../widgets/home_shimmer_skeleton.dart';

/// Loading State View matching Figma Frame 1:2238 (393 x 852).
class HomeLoadingView extends StatelessWidget {
  const HomeLoadingView({
    super.key,
    this.profile,
  });

  final UserProfileHeader? profile;

  @override
  Widget build(BuildContext context) {
    final headerProfile = profile ??
        const UserProfileHeader(
          name: AppStrings.defaultUserName,
          location: AppStrings.defaultLocation,
        );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            HomeHeaderSection(profile: headerProfile),
            const SizedBox(height: 16),
            const Expanded(
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: HomeShimmerSkeleton(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        currentIndex: 0,
        onTap: (_) {},
      ),
    );
  }
}
