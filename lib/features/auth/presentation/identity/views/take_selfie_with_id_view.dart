import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';

/// Screen for capturing or uploading a selfie with National ID matching Figma Frame 1:2030 ("Authenticate ID").
/// Features dashed upload area, photo tips with check badges, and authenticate button.
class TakeSelfieWithIdView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final ValueChanged<XFile?>? onAuthenticate;
  final Future<XFile?> Function(ImageSource source)? imagePickerHandler;
  final XFile? initialSelfie;

  const TakeSelfieWithIdView({
    super.key,
    this.onBackPressed,
    this.onAuthenticate,
    this.imagePickerHandler,
    this.initialSelfie,
  });

  @override
  State<TakeSelfieWithIdView> createState() => _TakeSelfieWithIdViewState();
}

class _TakeSelfieWithIdViewState extends State<TakeSelfieWithIdView> {
  XFile? _selfieImage;
  bool _showError = false;

  @override
  void initState() {
    super.initState();
    _selfieImage = widget.initialSelfie;
  }

  void _handleBack() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.authenticateId);
    }
  }

  Future<void> _pickSelfie(ImageSource source) async {
    try {
      XFile? picked;
      if (widget.imagePickerHandler != null) {
        picked = await widget.imagePickerHandler!(source);
      } else {
        final picker = ImagePicker();
        picked = await picker.pickImage(source: source);
      }

      if (picked != null) {
        setState(() {
          _selfieImage = picked;
          _showError = false;
        });
      }
    } catch (_) {}
  }

  void _handleAuthenticate() {
    if (_selfieImage == null) {
      setState(() => _showError = true);
      return;
    }

    if (widget.onAuthenticate != null) {
      widget.onAuthenticate!(_selfieImage);
    } else {
      // Future uploading progress & review flow (Frames 1:2065, 1:2095, 1:1957)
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
              _buildTopBar(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        _buildHeader(),
                        const SizedBox(height: 24),
                        _buildSelfieUploadBox(),
                        if (_showError) ...[
                          const SizedBox(height: 8),
                          Text(
                            AppStrings.selfieRequired,
                            style: GoogleFonts.alexandria(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.errorRed,
                            ),
                          ),
                        ],
                        const SizedBox(height: 28),
                        _buildTipsSection(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: _handleBack,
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

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.takeSelfieWithIdTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.takeSelfieWithIdSubtitle,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.33,
          ),
        ),
      ],
    );
  }

  Widget _buildSelfieUploadBox() {
    final bool isAdded = _selfieImage != null;

    return InkWell(
      onTap: () => _pickSelfie(ImageSource.gallery),
      borderRadius: BorderRadius.circular(38),
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: _showError
              ? AppColors.errorRed
              : (isAdded ? AppColors.primaryBlue : AppColors.textOnboardingDark),
          strokeWidth: _showError || isAdded ? 1.5 : 1.0,
          dashPattern: const [8, 8],
          borderRadius: 38,
        ),
        child: Container(
          width: double.infinity,
          height: 298,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isAdded && !kIsWeb && File(_selfieImage!.path).existsSync())
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    File(_selfieImage!.path),
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isAdded
                        ? AppColors.successGreenBg
                        : const Color(0xFF00A2FF).withValues(alpha: 0.23),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: isAdded
                      ? SvgPicture.asset(
                          AppAssets.icCheck,
                          width: 20,
                          height: 20,
                        )
                      : SvgPicture.asset(
                          AppAssets.icUpload,
                          width: 24,
                          height: 24,
                        ),
                ),
              const SizedBox(height: 16),
              Text(
                isAdded ? AppStrings.selfieAdded : AppStrings.selfieWithYourId,
                textAlign: TextAlign.center,
                style: GoogleFonts.alexandria(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                  height: 1.33,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isAdded ? AppStrings.replacePhoto : AppStrings.tapToUploadPhoto,
                textAlign: TextAlign.center,
                style: GoogleFonts.alexandria(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: isAdded ? AppColors.primaryBlue : AppColors.black,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipsSection() {
    return Column(
      children: const [
        _GuidanceTip(text: AppStrings.tipLookStraight),
        SizedBox(height: 8),
        _GuidanceTip(text: AppStrings.tipKeepIdVisible),
        SizedBox(height: 8),
        _GuidanceTip(text: AppStrings.tipUseGoodLighting),
      ],
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 12),
      child: CustomButton(
        text: AppStrings.authenticate,
        onPressed: _handleAuthenticate,
        height: 56,
        borderRadius: 40,
        backgroundColor: AppColors.primaryBlue,
        textColor: AppColors.white,
      ),
    );
  }
}

class _GuidanceTip extends StatelessWidget {
  final String text;

  const _GuidanceTip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.primaryBlue,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.icCheck,
            width: 12,
            height: 12,
            colorFilter: const ColorFilter.mode(
              AppColors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.alexandria(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final double borderRadius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashPattern,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        strokeWidth / 2,
        strokeWidth / 2,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashedPath = _createDashedPath(path, dashPattern);
    canvas.drawPath(dashedPath, paint);
  }

  Path _createDashedPath(Path source, List<double> pattern) {
    final Path dest = Path();
    for (final metric in source.computeMetrics()) {
      double distance = 0.0;
      int patternIndex = 0;
      while (distance < metric.length) {
        final double length = pattern[patternIndex % pattern.length];
        if (patternIndex.isEven) {
          dest.addPath(
            metric.extractPath(distance, distance + length),
            Offset.zero,
          );
        }
        distance += length;
        patternIndex++;
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}
