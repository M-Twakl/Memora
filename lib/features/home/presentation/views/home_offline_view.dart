import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/models/health_diary_item.dart';
import '../../domain/models/user_profile_header.dart';
import '../widgets/finish_questions_banner.dart';
import '../widgets/health_diary_card_section.dart';
import '../widgets/home_bottom_navigation_bar.dart';
import '../widgets/home_header_section.dart';

/// Offline Error State View matching Figma Frame 1:2194 (393 x 852).
class HomeOfflineView extends StatelessWidget {
  const HomeOfflineView({
    super.key,
    this.profile,
    this.onRetry,
    this.onFinishQuestionsTap,
    this.onAddNewDiaryTap,
  });

  final UserProfileHeader? profile;
  final VoidCallback? onRetry;
  final VoidCallback? onFinishQuestionsTap;
  final VoidCallback? onAddNewDiaryTap;

  @override
  Widget build(BuildContext context) {
    final headerProfile = profile ??
        const UserProfileHeader(
          name: AppStrings.defaultUserName,
          location: AppStrings.defaultLocation,
        );

    const offlineDiary = HealthDiaryItem(
      title: AppStrings.yourHealthDiary,
      subtitle: AppStrings.offlineHealthDiaryMessage,
      lastUpdatedText: '',
      isAvailable: false,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // Top Blue Header
            HomeHeaderSection(profile: headerProfile),

            // Scrollable / Centered Offline Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 16, bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Finish Questions Banner
                    FinishQuestionsBanner(
                      progress: headerProfile.healthQuestionsProgress,
                      onTap: onFinishQuestionsTap,
                    ),
                    const SizedBox(height: 16),

                    // Health Diary Card (Offline state: Add New · Unavailable offline)
                    HealthDiaryCardSection(
                      diary: offlineDiary,
                      onAddNew: onAddNewDiaryTap,
                    ),
                    const SizedBox(height: 24),

                    // Section Title: "Recommended Doctors"
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        AppStrings.recommendedDoctors,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Offline Error Box
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Wifi-off icon in soft rounded container
                            Container(
                              width: 64,
                              height: 64,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.primarySoft,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: SvgPicture.asset(
                                AppAssets.icWifiOff,
                                width: 32,
                                height: 32,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // "Unable To Load Home"
                            const Text(
                              AppStrings.unableToLoadHomeTitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),

                            // Supporting copy
                            const Text(
                              AppStrings.unableToLoadHomeSubtitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Retry Button
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: onRetry,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  AppStrings.tryAgain,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Footer disclaimer notice
                            const Text(
                              AppStrings.offlineFooterNotice,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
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
