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
import 'package:permission_handler/permission_handler.dart';

/// Access Denied screen matching Figma Frame 91:3084 ("Permission denied").
/// Displayed when the patient denies camera permission required for document scanning.
/// Automatically detects when the user returns from Settings with permission granted
/// and navigates back to the camera screen.
class CameraAccessDeniedView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onOpenSettings;
  final VoidCallback? onUploadFileInstead;
  final VoidCallback? onPermissionGranted;
  final Future<PermissionStatus> Function()? checkPermissionStatus;

  const CameraAccessDeniedView({
    super.key,
    this.onBackPressed,
    this.onOpenSettings,
    this.onUploadFileInstead,
    this.onPermissionGranted,
    this.checkPermissionStatus,
  });

  @override
  State<CameraAccessDeniedView> createState() => _CameraAccessDeniedViewState();
}

class _CameraAccessDeniedViewState extends State<CameraAccessDeniedView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissionAndResume();
    }
  }

  Future<void> _checkPermissionAndResume() async {
    final PermissionStatus status = widget.checkPermissionStatus != null
        ? await widget.checkPermissionStatus!()
        : await Permission.camera.status;

    if (status.isGranted || status.isLimited) {
      if (widget.onPermissionGranted != null) {
        widget.onPermissionGranted!();
      } else if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.pushReplacement(AppRoutes.cameraCapture);
        }
      }
    }
    // If not granted, do nothing: stay on permission denied screen
  }

  void _handleBack() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.chooseInputMethod);
    }
  }

  Future<void> _handleOpenSettings() async {
    if (widget.onOpenSettings != null) {
      widget.onOpenSettings!();
    } else {
      await openAppSettings();
    }
  }

  void _handleUploadFile() {
    if (widget.onUploadFileInstead != null) {
      widget.onUploadFileInstead!();
    } else {
      context.push(AppRoutes.uploadFile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: AdaptiveMaxWidthContainer(
          maxWidth: 480,
          alignment: Alignment.topCenter,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 1. Back Navigation Button (chevron-left / Frame 8)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: _handleBack,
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

                          const SizedBox(height: 8),

                          // 2. Section Header Title ("Scan documents")
                          Text(
                            AppStrings.scanDocuments,
                            style: GoogleFonts.alexandria(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textOnboardingDark,
                              height: 1.6,
                            ),
                          ),

                          const SizedBox(height: 48),

                          // 3. State Symbol (114x114 circular container with camera-off icon)
                          Center(
                            child: Container(
                              width: 114,
                              height: 114,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primaryBlue.withValues(alpha: 0.15),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  AppAssets.icCameraOff,
                                  width: 54,
                                  height: 54,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // 4. Content Introduction (Title & Supporting text)
                          Text(
                            AppStrings.cameraAccessOffTitle,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.alexandria(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textOnboardingDark,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              AppStrings.cameraAccessOffSupporting,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                                height: 1.4,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // 5. Settings Guidance path
                          Text(
                            AppStrings.settingsGuidance,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.alexandria(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // 6. Action Button ("Open Settings")
                          CustomButton(
                            text: AppStrings.openSettings,
                            height: 56,
                            borderRadius: 40,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                            onPressed: _handleOpenSettings,
                          ),

                          const Spacer(),

                          const SizedBox(height: 24),

                          // 7. Alternate Action ("Upload a file instead")
                          Center(
                            child: InkWell(
                              onTap: _handleUploadFile,
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 6.0,
                                ),
                                child: Text(
                                  AppStrings.uploadFileInstead,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.alexandria(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primaryBlue,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 4),

                          // 8. File guidance
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              AppStrings.uploadFileGuidance,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
