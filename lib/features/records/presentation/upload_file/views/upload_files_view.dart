import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/features/records/domain/models/uploaded_file_item.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';

/// Screen for uploading files supporting all design states:
/// - Empty state (Figma Frame 91:3103: "Upload files / Empty")
/// - Selected / Uploading & Success state (Figma Frame 91:2849: "upload file")
/// - Rejected files state (Figma Frame 91:3051: "Rejected files")
class UploadFilesView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final ValueChanged<List<UploadedFileItem>>? onConfirmAndSave;
  final List<UploadedFileItem>? initialFiles;
  final Future<List<PlatformFile>?> Function()? filePickerHandler;

  const UploadFilesView({
    super.key,
    this.onBackPressed,
    this.onConfirmAndSave,
    this.initialFiles,
    this.filePickerHandler,
  });

  @override
  State<UploadFilesView> createState() => _UploadFilesViewState();
}

class _UploadFilesViewState extends State<UploadFilesView> {
  late List<UploadedFileItem> _files;

  @override
  void initState() {
    super.initState();
    _files = widget.initialFiles != null
        ? List<UploadedFileItem>.from(widget.initialFiles!)
        : [];
  }

  bool get _hasFiles => _files.isNotEmpty;

  int get _attentionCount =>
      _files.where((f) => f.status == UploadFileStatus.rejected).length;

  int get _validCount =>
      _files.where((f) => f.status == UploadFileStatus.completed).length;

  bool get _isConfirmEnabled => _validCount > 0 && _attentionCount == 0;

  void _handleBack() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  Future<void> _pickFiles() async {
    try {
      if (widget.filePickerHandler != null) {
        final picked = await widget.filePickerHandler!();
        if (picked != null && picked.isNotEmpty) {
          _processSelectedFiles(picked);
        }
        return;
      }

      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png', 'docx', 'doc', 'txt'],
      );

      if (files.isNotEmpty) {
        _processSelectedFiles(files);
      }
    } catch (_) {
      // In case file picking is cancelled or fails
    }
  }

  void _processSelectedFiles(List<PlatformFile> files) {
    setState(() {
      for (final f in files) {
        final ext = (f.extension ?? '').toLowerCase();
        final name = f.name;
        final id = '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(10000)}';
        final size = f.lengthSync();

        if (ext != 'pdf' && ext != 'jpg' && ext != 'jpeg' && ext != 'png') {
          // Unsupported file type (Frame 91:3051)
          _files.add(UploadedFileItem(
            id: id,
            name: name,
            path: f.path,
            sizeBytes: size,
            status: UploadFileStatus.rejected,
            errorMessage: AppStrings.unsupportedFileTypeMessage,
            recoveryActionLabel: AppStrings.replaceFile,
          ));
        } else if (name.toLowerCase().contains('corrupt')) {
          // Corrupt / unreadable simulation
          _files.add(UploadedFileItem(
            id: id,
            name: name,
            path: f.path,
            sizeBytes: size,
            status: UploadFileStatus.rejected,
            errorMessage: AppStrings.corruptPdfMessage,
            recoveryActionLabel: AppStrings.retryReplace,
          ));
        } else {
          // Success completed file
          _files.add(UploadedFileItem(
            id: id,
            name: name,
            path: f.path,
            sizeBytes: size,
            status: UploadFileStatus.completed,
            progress: 1.0,
          ));
        }
      }
    });
  }

  void _removeFile(String id) {
    setState(() {
      _files.removeWhere((file) => file.id == id);
    });
  }

  Future<void> _replaceFile(String id) async {
    try {
      PlatformFile? newFile;
      if (widget.filePickerHandler != null) {
        final picked = await widget.filePickerHandler!();
        if (picked != null && picked.isNotEmpty) {
          newFile = picked.first;
        }
      } else {
        final result = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
        );
        if (result.isNotEmpty) {
          newFile = result.first;
        }
      }

      if (newFile != null) {
        setState(() {
          final index = _files.indexWhere((f) => f.id == id);
          if (index != -1) {
            _files[index] = UploadedFileItem(
              id: id,
              name: newFile!.name,
              path: newFile.path,
              sizeBytes: newFile.lengthSync(),
              status: UploadFileStatus.completed,
              progress: 1.0,
            );
          }
        });
      }
    } catch (_) {}
  }

  void _handleConfirmAndSave() {
    if (!_isConfirmEnabled) return;
    if (widget.onConfirmAndSave != null) {
      widget.onConfirmAndSave!(_files);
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
                        _buildUploadDashedBox(),
                        const SizedBox(height: 24),
                        if (!_hasFiles)
                          _buildEmptySelection()
                        else if (_attentionCount > 0)
                          _buildRejectedSelection()
                        else
                          _buildSelectedFilesList(),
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
          AppStrings.uploadFileTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.uploadFileSubtitle,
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

  Widget _buildUploadDashedBox() {
    return InkWell(
      onTap: _pickFiles,
      borderRadius: BorderRadius.circular(38),
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: AppColors.textOnboardingDark,
          strokeWidth: 1,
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
                  color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppAssets.icUpload,
                  width: 24,
                  height: 24,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.tapToChooseFiles,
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
                AppStrings.fromPhoneOrCloud,
                textAlign: TextAlign.center,
                style: GoogleFonts.alexandria(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptySelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.selected,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.noFilesSelectedYet,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.chooseFileToGetStarted,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.reviewFilesBeforeSaving,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.submittingText,
            height: 1.33,
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedFilesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.selected,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textOnboardingDark,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        ..._files.map((file) {
          if (file.status == UploadFileStatus.uploading) {
            return _buildUploadingCard(file);
          }
          return _buildSuccessCard(file);
        }),
      ],
    );
  }

  Widget _buildSuccessCard(UploadedFileItem file) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.uploadCardBorder,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.textOnboardingDark,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: AppColors.successGreenBg,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.icCheck,
              width: 16,
              height: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadingCard(UploadedFileItem file) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.uploadCardBorder,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            file.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textOnboardingDark,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.progressBarBg,
              borderRadius: BorderRadius.circular(13),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: file.progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRejectedSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppStrings.selected} · $_attentionCount ${AppStrings.filesNeedAttention}',
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        ..._files.map((file) {
          if (file.status == UploadFileStatus.rejected) {
            return _buildRejectedCard(file);
          } else if (file.status == UploadFileStatus.uploading) {
            return _buildUploadingCard(file);
          }
          return _buildSuccessCard(file);
        }),
        if (_validCount == 0) ...[
          const SizedBox(height: 4),
          Text(
            AppStrings.noValidFilesReady,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.submittingText,
              height: 1.33,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRejectedCard(UploadedFileItem file) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.errorRed,
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.alexandria(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
              ),
              InkWell(
                onTap: () => _removeFile(file.id),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    AppStrings.remove,
                    style: GoogleFonts.alexandria(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            file.errorMessage ?? AppStrings.unsupportedFileTypeMessage,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.errorRed,
              height: 1.33,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _replaceFile(file.id),
            child: Text(
              file.recoveryActionLabel ?? AppStrings.replaceFile,
              style: GoogleFonts.alexandria(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _isConfirmEnabled ? _handleConfirmAndSave : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _isConfirmEnabled
                ? AppColors.primaryBlue
                : AppColors.disabledButton,
            disabledBackgroundColor: AppColors.disabledButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            elevation: 0,
          ),
          child: Text(
            AppStrings.confirmAndSave,
            style: GoogleFonts.alexandria(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _isConfirmEnabled
                  ? AppColors.splashBackground
                  : AppColors.submittingText,
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom painter for dashed rounded border matching the 8, 8 dash pattern in Figma.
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
            metric.extractPath(distance, min(distance + length, metric.length)),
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
