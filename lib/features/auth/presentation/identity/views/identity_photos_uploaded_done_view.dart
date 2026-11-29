import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';

/// Screen displayed after identity photos have been uploaded matching Figma Frame 1:1957 ("done").
/// Features confirmation checkmark emblem, "Under review" status pill, and Done action button.
class IdentityPhotosUploadedDoneView extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onDonePressed;

  const IdentityPhotosUploadedDoneView({
    super.key,
    this.onBackPressed,
    this.onDonePressed,
  });

  void _handleBack(BuildContext context) {
    if (onBackPressed != null) {
      onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  void _handleDone(BuildContext context) {
    if (onDonePressed != null) {
      onDonePressed!();
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: AdaptiveMaxWidthContainer(
          maxWidth: 480,
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 1. Large Check Emblem (Frame 146, 114x114)
                        Container(
                          width: 114,
                          height: 114,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            AppAssets.icCheckLarge,
                            width: 60,
                            height: 60,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // 2. Title & Supporting Text
                        Text(
                          AppStrings.photosUploadedTitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.photosUploadedSubtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 3. Status Badge: "Under review"
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD8EFFF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppStrings.underReview,
                            style: GoogleFonts.alexandria(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 4. Bottom Action Button
              _buildBottomButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 12, bottom: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: () => _handleBack(context),
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.centerLeft,
            child: SvgPicture.asset(
              AppAssets.icBack,
              width: 24,
              height: 24,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 12),
      child: CustomButton(
        text: AppStrings.done,
        onPressed: () => _handleDone(context),
        height: 56,
        borderRadius: 40,
        backgroundColor: AppColors.primaryBlue,
        textColor: AppColors.white,
      ),
    );
  }
}
