import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Patient QR Screen matching Figma Frame 1:2289 (393 x 852).
class PatientQrView extends StatelessWidget {
  const PatientQrView({
    super.key,
    this.userName = AppStrings.defaultProfileUserName,
    this.avatarUrl,
    this.assetImagePath = AppAssets.patientNoah,
    this.onBackTap,
    this.onDoctorPreviewTap,
  });

  final String userName;
  final String? avatarUrl;
  final String? assetImagePath;
  final VoidCallback? onBackTap;
  final VoidCallback? onDoctorPreviewTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.primary,
            size: 20,
          ),
          onPressed: onBackTap ?? () => Navigator.maybePop(context),
        ),
        title: Text(
          AppStrings.patientQr,
          style: AppTextStyles.heading3.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Preview as doctor card (Frame 194)
              _buildDoctorPreviewCard(context),
              const SizedBox(height: 48),

              // Raised QR Code Card (256x256 with drop shadow)
              _buildQrCodeCard(),
              const SizedBox(height: 16),

              // Avatar & Name Row (Frame 214)
              _buildAvatarNameRow(),
              const SizedBox(height: 48),

              // State Notice Banner (Frame 1:2310)
              _buildStateNoticeBanner(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorPreviewCard(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onDoctorPreviewTap ??
            () {
              context.push(AppRoutes.doctorMedicalRecordPreview);
            },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFBFBFB),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.08),
                blurRadius: 16,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              SvgPicture.asset(
                AppAssets.icEye,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.previewAsDoctor,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textOnboardingDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      AppStrings.previewAsDoctorSubtitle,
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.dotInactive,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQrCodeCard() {
    return Container(
      width: 256,
      height: 256,
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.12),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Center(
        child: SvgPicture.asset(
          AppAssets.patientQrCode,
          width: 224,
          height: 224,
        ),
      ),
    );
  }

  Widget _buildAvatarNameRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primarySoft,
          ),
          child: ClipOval(
            child: avatarUrl != null && avatarUrl!.isNotEmpty
                ? Image.network(
                    avatarUrl!,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        _buildAvatarFallback(),
                  )
                : _buildAvatarFallback(),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          userName,
          style: AppTextStyles.bodyLarge.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textOnboardingDark,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatarFallback() {
    return Image.asset(
      assetImagePath ?? AppAssets.patientNoah,
      width: 32,
      height: 32,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(
          Icons.person_rounded,
          size: 18,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildStateNoticeBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF8FF),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppAssets.icInfoCircle,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              Color(0xFF1185D3),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppStrings.patientQrNotice,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12,
                color: const Color(0xFF1185D3),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
