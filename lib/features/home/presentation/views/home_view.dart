import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import '../../domain/models/doctor_card_item.dart';
import '../../domain/models/donation_case_item.dart';
import '../../domain/models/health_diary_item.dart';
import '../../domain/models/user_profile_header.dart';
import '../widgets/cases_need_help_section.dart';
import '../widgets/doctor_horizontal_list_section.dart';
import '../widgets/finish_questions_banner.dart';
import '../widgets/health_diary_card_section.dart';
import '../widgets/home_header_section.dart';
import '../widgets/medical_categories_section.dart';

/// Main Home Dashboard Screen matching Figma Frame 1:2868 (390 x 2205).
class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
    this.profile,
    this.healthDiary,
    this.categories,
    this.lastVisitedDoctors,
    this.onlineDoctors,
    this.doctorsNearYou,
    this.donationCase,
    this.onFinishQuestionsTap,
    this.onAddNewDiaryTap,
    this.onDoctorSelected,
    this.onDoctorChat,
    this.onDonateNowTap,
    this.onQrTap,
    this.onNotificationTap,
    this.onProfileTap,
  });

  final UserProfileHeader? profile;
  final HealthDiaryItem? healthDiary;
  final List<String>? categories;
  final List<DoctorCardItem>? lastVisitedDoctors;
  final List<DoctorCardItem>? onlineDoctors;
  final List<DoctorCardItem>? doctorsNearYou;
  final DonationCaseItem? donationCase;
  final VoidCallback? onFinishQuestionsTap;
  final VoidCallback? onAddNewDiaryTap;
  final ValueChanged<DoctorCardItem>? onDoctorSelected;
  final ValueChanged<DoctorCardItem>? onDoctorChat;
  final VoidCallback? onDonateNowTap;
  final VoidCallback? onQrTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedCategoryIndex = 0;

  static const List<String> _defaultCategories = [
    'All',
    'Internal Medicine',
    'Pediatrics',
    'Gynecology',
    'Cardiology',
    'Neurology',
  ];

  static const List<DoctorCardItem> _defaultDoctors = [
    DoctorCardItem(
      id: 'doc-1',
      name: 'Dr. Noah Samer',
      specialty: 'Internal Medicine',
      rating: 4.8,
      distanceKm: 2,
      yearsExperience: 12,
      isOnline: true,
    ),
    DoctorCardItem(
      id: 'doc-2',
      name: 'Dr. Sarah Smith',
      specialty: 'Pediatrics',
      rating: 4.9,
      distanceKm: 4,
      yearsExperience: 8,
      isOnline: true,
    ),
    DoctorCardItem(
      id: 'doc-3',
      name: 'Dr. Ahmed Khaled',
      specialty: 'Cardiology',
      rating: 4.7,
      distanceKm: 5,
      yearsExperience: 15,
      isOnline: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile ??
        const UserProfileHeader(
          name: AppStrings.defaultUserName,
          location: AppStrings.defaultLocation,
          unreadNotificationsCount: 1,
          healthQuestionsProgress: 0.3,
        );

    final diary = widget.healthDiary ??
        const HealthDiaryItem(
          title: AppStrings.yourHealthDiary,
          subtitle: AppStrings.healthDiarySubtitle,
          lastUpdatedText: AppStrings.lastUpdatedYesterday,
        );

    final categories = widget.categories ?? _defaultCategories;
    final lastVisited = widget.lastVisitedDoctors ?? _defaultDoctors;
    final onlineDocs = widget.onlineDoctors ?? _defaultDoctors;
    final nearDocs = widget.doctorsNearYou ?? _defaultDoctors;

    final donationCase = widget.donationCase ??
        const DonationCaseItem(
          id: 'case-1',
          title: AppStrings.casesNeedYourHelp,
          description:
              'A young patient requiring immediate medical financial assistance for crucial surgery. Together we make an impactful difference in recovering lives.',
          posterImagePath: 'assets/images/donation_sample_post.png',
        );

    void handleChat(DoctorCardItem doctor) {
      if (widget.onDoctorChat != null) {
        widget.onDoctorChat!(doctor);
      } else {
        final conversation = ChatConversation(
          id: 'conv_${doctor.id}',
          doctorId: doctor.id,
          doctorName: doctor.name,
          doctorImage: doctor.avatarUrl ?? AppAssets.doctorSarahProfile,
          lastMessage: 'Typing...',
          lastMessageTime: '18:23',
          isOnline: doctor.isOnline,
        );
        context.push(AppRoutes.chatDetail, extra: conversation);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // Blue Header
            HomeHeaderSection(
              profile: profile,
              onQrTap: widget.onQrTap ??
                  () {
                    context.push(AppRoutes.patientQr);
                  },
              onNotificationTap: widget.onNotificationTap,
              onProfileTap: widget.onProfileTap ??
                  () {
                    context.push(AppRoutes.profile);
                  },
            ),

            // Scrollable Content
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(
                  top: 16,
                  bottom: MediaQuery.paddingOf(context).bottom + 96,
                ),
                children: [
                  // Finish Questions Prompt
                  FinishQuestionsBanner(
                    progress: profile.healthQuestionsProgress,
                    onTap: widget.onFinishQuestionsTap,
                  ),
                  const SizedBox(height: 16),

                  // Health Diary Card
                  HealthDiaryCardSection(
                    diary: diary,
                    onAddNew: widget.onAddNewDiaryTap,
                  ),
                  const SizedBox(height: 20),

                  // Category Chips
                  MedicalCategoriesSection(
                    categories: categories,
                    selectedIndex: _selectedCategoryIndex,
                    onCategorySelected: (index) {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Last Visited Doctors
                  DoctorHorizontalListSection(
                    title: AppStrings.lastVisitedDoctors,
                    doctors: lastVisited,
                    onDoctorSelected: widget.onDoctorSelected ??
                        (doctor) => context.push(AppRoutes.doctorDetails),
                    onDoctorChat: handleChat,
                  ),
                  const SizedBox(height: 24),

                  // Online Doctors
                  DoctorHorizontalListSection(
                    title: AppStrings.onlineDoctors,
                    doctors: onlineDocs,
                    onDoctorSelected: widget.onDoctorSelected ??
                        (doctor) => context.push(AppRoutes.doctorDetails),
                    onDoctorChat: handleChat,
                  ),
                  const SizedBox(height: 24),

                  // Doctors Near You
                  DoctorHorizontalListSection(
                    title: AppStrings.doctorsNearYou,
                    doctors: nearDocs,
                    onDoctorSelected: widget.onDoctorSelected ??
                        (doctor) => context.push(AppRoutes.doctorDetails),
                    onDoctorChat: handleChat,
                  ),
                  const SizedBox(height: 28),

                  // Cases Need Your Help
                  CasesNeedHelpSection(
                    caseItem: donationCase,
                    onSeeAll: () => context.push(AppRoutes.donation),
                    onDonateNow: widget.onDonateNowTap ??
                        () => context.push(AppRoutes.donation),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
