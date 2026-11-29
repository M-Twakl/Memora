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

/// Screen for authenticating National ID cards matching Figma Frame 1:1899.
/// Provides upload prompts for Front & Back of National ID along with quality guidance.
class AuthenticateIdView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final ValueChanged<({XFile? front, XFile? back})>? onNext;
  final Future<XFile?> Function(ImageSource source)? imagePickerHandler;
  final XFile? initialFront;
  final XFile? initialBack;

  const AuthenticateIdView({
    super.key,
    this.onBackPressed,
    this.onNext,
    this.imagePickerHandler,
    this.initialFront,
    this.initialBack,
  });

  @override
  State<AuthenticateIdView> createState() => _AuthenticateIdViewState();
}

class _AuthenticateIdViewState extends State<AuthenticateIdView> {
  XFile? _frontImage;
  XFile? _backImage;
  bool _showMissingBackError = false;

  @override
  void initState() {
    super.initState();
    _frontImage = widget.initialFront;
    _backImage = widget.initialBack;
  }

  bool get _canProceed => _frontImage != null && _backImage != null;

  void _handleBack() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  Future<void> _pickImage({required bool isFront, required ImageSource source}) async {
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
          if (isFront) {
            _frontImage = picked;
          } else {
            _backImage = picked;
            _showMissingBackError = false;
          }
        });
      }
    } catch (_) {}
  }

  void _handleNext() {
    if (_frontImage != null && _backImage == null) {
      setState(() => _showMissingBackError = true);
      return;
    }

    if (!_canProceed) return;

    if (widget.onNext != null) {
      widget.onNext!((front: _frontImage, back: _backImage));
    } else {
      context.push(AppRoutes.verifyIdentityStep);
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
                        _buildIdCardsSection(),
                        if (_showMissingBackError) ...[
                          const SizedBox(height: 8),
                          Text(
                            AppStrings.bothSidesRequired,
                            style: GoogleFonts.alexandria(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.errorRed,
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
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
          AppStrings.uploadYourIdTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.uploadYourIdSubtitle,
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

  Widget _buildIdCardsSection() {
    return Column(
      children: [
        _buildUploadBox(
          title: AppStrings.frontOfId,
          description: AppStrings.tapToUploadPhoto,
          isFront: true,
          image: _frontImage,
          preferredSource: ImageSource.gallery,
        ),
        const SizedBox(height: 16),
        _buildUploadBox(
          title: AppStrings.backOfId,
          description: AppStrings.tapToUploadPhoto,
          isFront: false,
          image: _backImage,
          preferredSource: ImageSource.gallery,
          hasError: _showMissingBackError,
        ),
      ],
    );
  }

  Widget _buildUploadBox({
    required String title,
    required String description,
    required bool isFront,
    required XFile? image,
    required ImageSource preferredSource,
    bool hasError = false,
  }) {
    final bool isAdded = image != null;

    return InkWell(
      onTap: () => _pickImage(isFront: isFront, source: preferredSource),
      borderRadius: BorderRadius.circular(38),
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: hasError
              ? AppColors.errorRed
              : (isAdded ? AppColors.primaryBlue : AppColors.textOnboardingDark),
          strokeWidth: hasError || isAdded ? 1.5 : 1.0,
          dashPattern: const [8, 8],
          borderRadius: 38,
        ),
        child: Container(
          width: double.infinity,
          height: 188,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
                isAdded ? '$title added' : title,
                textAlign: TextAlign.center,
                style: GoogleFonts.alexandria(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                  height: 1.33,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                isAdded ? AppStrings.replacePhoto : description,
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
        _GuidanceTip(text: AppStrings.tipFlatSurface),
        SizedBox(height: 8),
        _GuidanceTip(text: AppStrings.tipReadableText),
        SizedBox(height: 8),
        _GuidanceTip(text: AppStrings.tipAvoidGlare),
      ],
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _handleNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: _canProceed
                ? AppColors.primaryBlue
                : AppColors.disabledButton,
            disabledBackgroundColor: AppColors.disabledButton,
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
              color: _canProceed
                  ? AppColors.splashBackground
                  : AppColors.submittingText,
            ),
          ),
        ),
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
            width: 14,
            height: 14,
            colorFilter: const ColorFilter.mode(
              AppColors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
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
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final path = Path()..addRRect(rrect);
    final dashedPath = _createDashedPath(path, dashPattern);

    canvas.drawPath(dashedPath, paint);
  }

  Path _createDashedPath(Path source, List<double> pattern) {
    final path = Path();
    for (final metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      int patternIndex = 0;

      while (distance < metric.length) {
        final length = pattern[patternIndex % pattern.length];
        if (draw) {
          path.addPath(
            metric.extractPath(distance, (distance + length).clamp(0.0, metric.length)),
            Offset.zero,
          );
        }
        distance += length;
        draw = !draw;
        patternIndex++;
      }
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}
