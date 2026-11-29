import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/patient_qa_progress_bar.dart';
import 'package:memora/features/records/domain/models/uploaded_file_item.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';

/// Full-screen Input Method selection screen matching Figma Frame 1:1587.
/// Allows patient to choose how to import past medical records:
/// - Scan documents
/// - Take a photo
/// - Upload a file
/// - Choose from gallery
/// - Ask my clinics to send them
class ChooseInputMethodView extends StatelessWidget {
  final VoidCallback? onScanDocuments;
  final VoidCallback? onTakePhoto;
  final VoidCallback? onUploadFile;
  final VoidCallback? onChooseFromGallery;
  final VoidCallback? onAskClinicsToSend;
  final VoidCallback? onSkipPressed;
  final VoidCallback? onBackPressed;
  final Future<List<XFile>?> Function()? galleryPickerHandler;

  const ChooseInputMethodView({
    super.key,
    this.onScanDocuments,
    this.onTakePhoto,
    this.onUploadFile,
    this.onChooseFromGallery,
    this.onAskClinicsToSend,
    this.onSkipPressed,
    this.onBackPressed,
    this.galleryPickerHandler,
  });

  void _handleBack(BuildContext context) {
    if (onBackPressed != null) {
      onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  void _handleSkip(BuildContext context) {
    if (onSkipPressed != null) {
      onSkipPressed!();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Skipped adding past records.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleScan(BuildContext context) {
    if (onScanDocuments != null) {
      onScanDocuments!();
    } else {
      context.push(AppRoutes.scanDocuments);
    }
  }

  void _handleCamera(BuildContext context) {
    if (onTakePhoto != null) {
      onTakePhoto!();
    } else {
      context.push(AppRoutes.cameraCapture);
    }
  }

  void _handleUpload(BuildContext context) {
    if (onUploadFile != null) {
      onUploadFile!();
    } else {
      context.push(AppRoutes.uploadFile);
    }
  }

  void _handleGallery(BuildContext context) async {
    if (onChooseFromGallery != null) {
      onChooseFromGallery!();
      return;
    }

    try {
      List<XFile>? pickedFiles;
      if (galleryPickerHandler != null) {
        pickedFiles = await galleryPickerHandler!();
      } else {
        final picker = ImagePicker();
        pickedFiles = await picker.pickMultiImage();
      }

      if (pickedFiles != null && pickedFiles.isNotEmpty && context.mounted) {
        final uploadedItems = pickedFiles.map((xFile) {
          return UploadedFileItem(
            id: '${DateTime.now().millisecondsSinceEpoch}_${xFile.name}',
            name: xFile.name,
            path: xFile.path,
            status: UploadFileStatus.completed,
            progress: 1.0,
          );
        }).toList();

        context.push(
          AppRoutes.uploadFile,
          extra: uploadedItems,
        );
      }
    } catch (_) {
      // User cancelled or picker failed
    }
  }

  void _handleClinics(BuildContext context) {
    if (onAskClinicsToSend != null) {
      onAskClinicsToSend!();
    } else {
      context.push(AppRoutes.aiDataExtraction);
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
                          // 1. Back Navigation Button (Frame 8)
                          Align(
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

                          const SizedBox(height: 8),

                          // 2. Section Header (Frame 141)
                          Text(
                            AppStrings.addPastRecordsTitle,
                            style: GoogleFonts.alexandria(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textOnboardingDark,
                              height: 32 / 20,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppStrings.addPastRecordsSubtitle,
                            style: GoogleFonts.alexandria(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                              color: AppColors.textOnboardingDark,
                              height: 16 / 12,
                            ),
                          ),

                          const SizedBox(height: 22),

                          // 3. Progress Bar (100% full, matching Frame 1:1593)
                          const PatientQaProgressBar(
                            currentStep: 9,
                            totalSteps: 9,
                          ),

                          const SizedBox(height: 32),

                          // 4. Action Buttons (Frame 135)
                          CustomButton(
                            text: AppStrings.scanDocuments,
                            onPressed: () => _handleScan(context),
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                          ),
                          const SizedBox(height: 16),
                          CustomButton(
                            text: AppStrings.takePhoto,
                            onPressed: () => _handleCamera(context),
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                          ),
                          const SizedBox(height: 16),
                          CustomButton(
                            text: AppStrings.uploadFile,
                            onPressed: () => _handleUpload(context),
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                          ),
                          const SizedBox(height: 16),
                          CustomButton(
                            text: AppStrings.chooseFromGallery,
                            onPressed: () => _handleGallery(context),
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                          ),
                          const SizedBox(height: 16),
                          CustomButton(
                            text: AppStrings.askClinicsToSend,
                            onPressed: () => _handleClinics(context),
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: AppColors.primaryBlue,
                            textColor: AppColors.white,
                          ),

                          const Spacer(),

                          const SizedBox(height: 24),

                          // 5. Skip for now link (Frame 142)
                          Center(
                            child: InkWell(
                              onTap: () => _handleSkip(context),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 6.0,
                                ),
                                child: Text(
                                  AppStrings.skipForNow,
                                  style: GoogleFonts.alexandria(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.textOnboardingDark,
                                  ),
                                ),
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
