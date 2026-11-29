import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';

/// Screen for transition step "Verify Your Identity" matching Figma Frame 1:1944 ("next step").
/// Prompts the user before taking a selfie with their ID.
class VerifyIdentityStepView extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onNext;

  const VerifyIdentityStepView({
    super.key,
    this.onBackPressed,
    this.onNext,
  });

  void _handleBack(BuildContext context) {
    if (onBackPressed != null) {
      onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  void _handleNext(BuildContext context) {
    if (onNext != null) {
      onNext!();
    } else {
      context.push(AppRoutes.authenticateId);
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
                        // Circular shield emblem (Frame 146, 114x114)
                        Container(
                          width: 114,
                          height: 114,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            AppAssets.icShieldUser,
                            width: 65,
                            height: 65,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Title & Subtitle (Frame 138)
                        Text(
                          AppStrings.verifyYourIdentityTitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.verifyYourIdentitySubtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnboardingDark,
                            height: 1.33,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _buildBottomButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: () => _handleBack(context),
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.icBack,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.textOnboardingDark,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () => _handleNext(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            elevation: 0,
          ),
          child: Text(
            AppStrings.next,
            style: GoogleFonts.alexandria(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.splashBackground,
            ),
          ),
        ),
      ),
    );
  }
}
