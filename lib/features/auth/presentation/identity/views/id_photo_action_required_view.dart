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

/// Screen displayed when an uploaded ID photo is rejected by verification matching Figma Frame 1:2004 (" Action required").
/// Features scanner emblem, rejection badge, alert notice for blurry text/glare, quality guidance, and retake actions.
class IdPhotoActionRequiredView extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onRetakePhoto;
  final VoidCallback? onBackToIdPhotos;
  final String? customRejectionMessage;

  const IdPhotoActionRequiredView({
    super.key,
    this.onBackPressed,
    this.onRetakePhoto,
    this.onBackToIdPhotos,
    this.customRejectionMessage,
  });

  void _handleBack(BuildContext context) {
    if (onBackPressed != null) {
      onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.authenticateId);
    }
  }

  void _handleRetake(BuildContext context) {
    if (onRetakePhoto != null) {
      onRetakePhoto!();
    } else {
      context.push(AppRoutes.authenticateId);
    }
  }

  void _handleBackToPhotos(BuildContext context) {
    if (onBackToIdPhotos != null) {
      onBackToIdPhotos!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.authenticateId);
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
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 12),

                        // 1. Scanner Emblem (Frame 1:2011, 114x114)
                        Container(
                          width: 114,
                          height: 114,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            AppAssets.icScanLine,
                            width: 54,
                            height: 54,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 2. Title & Supporting Text (Frame 1:2014)
                        Text(
                          AppStrings.retakeYourIdPhotoTitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppStrings.retakeYourIdPhotoSubtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 3. Status Pill Badge: "Action required" (Frame 1:2017)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4F3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppStrings.actionRequired,
                            style: GoogleFonts.alexandria(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFFD22B2B),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 4. Alert Banner: "ID photo rejected: text is blurry or obscured by glare." (Frame 1:2019)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                AppAssets.icCircleAlert,
                                width: 18,
                                height: 18,
                                colorFilter: const ColorFilter.mode(
                                  Color(0xFFD22B2B),
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  customRejectionMessage ??
                                      AppStrings.idPhotoRejectedNotice,
                                  style: GoogleFonts.alexandria(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xFFD22B2B),
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 5. Retake Guidance Checklist (Frame 1:2023)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildGuidanceTip(AppStrings.tipFlatSurface),
                              const SizedBox(height: 8),
                              _buildGuidanceTip(AppStrings.tipKeepCornersVisible),
                              const SizedBox(height: 8),
                              _buildGuidanceTip(AppStrings.tipGoodLighting),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),

              // 6. Bottom Screen Actions (Frame 1:2006)
              _buildBottomActions(context),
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

  Widget _buildGuidanceTip(String tip) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '•  ',
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        Expanded(
          child: Text(
            tip,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomButton(
            text: AppStrings.retakeIdPhotoButton,
            onPressed: () => _handleRetake(context),
            height: 56,
            borderRadius: 40,
            backgroundColor: AppColors.primaryBlue,
            textColor: AppColors.white,
          ),
          const SizedBox(height: 16),
          Center(
            child: InkWell(
              onTap: () => _handleBackToPhotos(context),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  AppStrings.backToIdPhotos,
                  style: GoogleFonts.alexandria(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
