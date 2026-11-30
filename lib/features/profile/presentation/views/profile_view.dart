import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/profile_menu_item.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_group.dart';

/// Main Profile Tab Screen matching Figma Frame 1:2314 (393 x 1322).
class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    this.userName = AppStrings.defaultProfileUserName,
    this.avatarUrl,
    this.assetImagePath = AppAssets.doctorSarahProfile,
    this.appVersion = AppStrings.defaultAppVersion,
    this.showBackButton = false,
    this.onBackTap,
    this.onEditProfileTap,
    this.onDonationTap,
    this.onMedicalHistoryTap,
    this.onAccountInfoTap,
    this.onChangePasswordTap,
    this.onDeleteAccountTap,
    this.onNotificationsTap,
    this.onLanguageTap,
    this.onDarkModeTap,
    this.onLocationSettingsTap,
    this.onPrivacySettingsTap,
    this.onContactUsTap,
    this.onFaqsTap,
    this.onReportProblemTap,
    this.onPrivacyPolicyTap,
    this.onTermsTap,
    this.onAboutUsTap,
    this.onLogoutTap,
    this.onPatientQrTap,
  });

  final String userName;
  final String? avatarUrl;
  final String? assetImagePath;
  final String appVersion;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final VoidCallback? onEditProfileTap;
  final VoidCallback? onDonationTap;
  final VoidCallback? onMedicalHistoryTap;
  final VoidCallback? onAccountInfoTap;
  final VoidCallback? onChangePasswordTap;
  final VoidCallback? onDeleteAccountTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onLanguageTap;
  final VoidCallback? onDarkModeTap;
  final VoidCallback? onLocationSettingsTap;
  final VoidCallback? onPrivacySettingsTap;
  final VoidCallback? onContactUsTap;
  final VoidCallback? onFaqsTap;
  final VoidCallback? onReportProblemTap;
  final VoidCallback? onPrivacyPolicyTap;
  final VoidCallback? onTermsTap;
  final VoidCallback? onAboutUsTap;
  final VoidCallback? onLogoutTap;
  final VoidCallback? onPatientQrTap;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom + 96.0;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: showBackButton
            ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
                onPressed: onBackTap ?? () => Navigator.maybePop(context),
              )
            : null,
        title: Text(
          AppStrings.profile,
          style: AppTextStyles.heading3.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: bottomPadding,
        ),
        children: [
          // User Avatar & Name Header
          ProfileHeader(
            userName: userName,
            avatarUrl: avatarUrl,
            assetImagePath: assetImagePath,
            onAvatarTap: onPatientQrTap ??
                () {
                  context.push(AppRoutes.patientQr);
                },
          ),
          const SizedBox(height: 24),

          // Group 1: Edit Profile, Donation, Medical History
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icEditProfile,
                title: AppStrings.editProfile,
                onTap: onEditProfileTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icNavDonation,
                title: AppStrings.donation,
                onTap: onDonationTap ??
                    () {
                      context.push(AppRoutes.donation);
                    },
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icMedicalHistory,
                title: AppStrings.medicalHistory,
                onTap: onMedicalHistoryTap,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 2: Account Information, Change Password, Delete Account
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icIdCard,
                title: AppStrings.accountInformation,
                onTap: onAccountInfoTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icLock,
                title: AppStrings.changePassword,
                onTap: onChangePasswordTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icTrash,
                title: AppStrings.deleteAccount,
                onTap: onDeleteAccountTap,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 3: Notifications, Language, Dark Mode, Location Settings
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icNotificationBell,
                title: AppStrings.notifications,
                onTap: onNotificationsTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icLanguages,
                title: AppStrings.language,
                onTap: onLanguageTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icDarkMode,
                title: AppStrings.darkMode,
                onTap: onDarkModeTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icMapPin,
                title: AppStrings.locationSettings,
                onTap: onLocationSettingsTap,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 4: Privacy Settings
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icShieldUser,
                title: AppStrings.privacySettings,
                onTap: onPrivacySettingsTap,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 5: Contact Us, FAQs, Report a Problem
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icPhoneCall,
                title: AppStrings.contactUs,
                onTap: onContactUsTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icFaq,
                title: AppStrings.faqs,
                onTap: onFaqsTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icReportProblem,
                title: AppStrings.reportAProblem,
                onTap: onReportProblemTap,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 6: Privacy Policy, Terms & Conditions, About Us, App Version
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icShieldUser,
                title: AppStrings.privacyPolicy,
                onTap: onPrivacyPolicyTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icTerms,
                title: AppStrings.termsAndConditions,
                onTap: onTermsTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icInfoCircle,
                title: AppStrings.aboutUs,
                onTap: onAboutUsTap,
              ),
              ProfileMenuItem(
                iconAsset: AppAssets.icInfoCircle,
                title: AppStrings.appVersion,
                trailing: Text(
                  appVersion,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Group 7: Log Out (Destructive red)
          ProfileMenuGroup(
            items: [
              ProfileMenuItem(
                iconAsset: AppAssets.icLogout,
                title: AppStrings.logOut,
                isDestructive: true,
                onTap: onLogoutTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
