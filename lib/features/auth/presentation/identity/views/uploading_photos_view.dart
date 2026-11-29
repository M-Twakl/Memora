import 'dart:async';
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

/// Screen displaying animated photo transfer progress matching Figma Frames 1:2065 & 1:2095 ("Uploading photos").
/// Features overall percentage indicator, smooth progress bar, item status pills, and transition to Done state.
class UploadingPhotosView extends StatefulWidget {
  final VoidCallback? onDonePressed;
  final double? initialProgress;
  final bool animateAutomatically;
  final Duration animationDuration;

  const UploadingPhotosView({
    super.key,
    this.onDonePressed,
    this.initialProgress,
    this.animateAutomatically = true,
    this.animationDuration = const Duration(milliseconds: 1500),
  });

  @override
  State<UploadingPhotosView> createState() => _UploadingPhotosViewState();
}

class _UploadingPhotosViewState extends State<UploadingPhotosView>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  Timer? _stepTimer;
  double _currentProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _currentProgress = widget.initialProgress ?? (widget.animateAutomatically ? 0.0 : 0.6);

    _progressController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    if (widget.initialProgress != null) {
      _currentProgress = widget.initialProgress!;
    } else if (widget.animateAutomatically) {
      _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
      )..addListener(() {
          setState(() {
            _currentProgress = _progressAnimation.value;
          });
        });

      _progressController.forward();
    }
  }

  @override
  void dispose() {
    _stepTimer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  bool get _isComplete => _currentProgress >= 1.0;

  int get _percentage => (_currentProgress * 100).clamp(0, 100).toInt();

  void _handleDone(BuildContext context) {
    if (widget.onDonePressed != null) {
      widget.onDonePressed!();
    } else {
      context.push(AppRoutes.identityPhotosUploadedDone);
    }
  }

  String _getFrontStatus() {
    return AppStrings.transferred;
  }

  String _getBackStatus() {
    if (_currentProgress >= 0.8) {
      return AppStrings.transferred;
    } else if (_currentProgress >= 0.4) {
      return 'Uploading · 80%';
    } else {
      return AppStrings.waiting;
    }
  }

  String _getSelfieStatus() {
    if (_currentProgress >= 1.0) {
      return AppStrings.transferred;
    } else if (_currentProgress >= 0.8) {
      return 'Uploading · 50%';
    } else {
      return AppStrings.waiting;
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
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 16),

                        // 1. Cloud Upload Emblem (114x114)
                        Container(
                          width: 114,
                          height: 114,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            AppAssets.icCloudUpload,
                            width: 54,
                            height: 54,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 2. Titles (Frame 1:2068)
                        Text(
                          AppStrings.uploadingYourPhotosTitle,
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
                          AppStrings.uploadingYourPhotosSubtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnboardingDark,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // 3. Progress Row & Bar (Frame 1:2077)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppStrings.sendingPhotos,
                              style: GoogleFonts.alexandria(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            Text(
                              '$_percentage%',
                              style: GoogleFonts.alexandria(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Animated Linear Progress Bar (Height 6, radius 3)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: _currentProgress,
                            minHeight: 6,
                            backgroundColor: const Color(0xFFD9D9D9),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.primaryBlue,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // 4. File Upload Items List (Frame 1:2080)
                        _buildFileTransferCard(
                          title: AppStrings.frontOfId,
                          status: _getFrontStatus(),
                        ),
                        const SizedBox(height: 12),
                        _buildFileTransferCard(
                          title: AppStrings.backOfId,
                          status: _getBackStatus(),
                        ),
                        const SizedBox(height: 12),
                        _buildFileTransferCard(
                          title: AppStrings.selfieWithYourId,
                          status: _getSelfieStatus(),
                        ),

                        const SizedBox(height: 28),

                        // 5. Verification Disclaimer (Frame 1:2089 - hidden on 100% completion)
                        if (!_isComplete)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              AppStrings.uploadingDisclaimer,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF6B7280),
                                height: 1.4,
                              ),
                            ),
                          ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),

              // 6. Bottom Action Button (Frame 1:2091 & 1:2097)
              _buildBottomButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileTransferCard({
    required String title,
    required String status,
  }) {
    return Container(
      width: double.infinity,
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.alexandria(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textOnboardingDark,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            status,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 12),
      child: _isComplete
          ? CustomButton(
              text: AppStrings.done,
              onPressed: () => _handleDone(context),
              height: 56,
              borderRadius: 40,
              backgroundColor: AppColors.primaryBlue,
              textColor: AppColors.white,
            )
          : Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF6B7280),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    AppStrings.uploadingButton,
                    style: GoogleFonts.alexandria(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
