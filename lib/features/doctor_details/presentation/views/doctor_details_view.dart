import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../chat/domain/models/chat_conversation_model.dart';
import '../../domain/models/doctor_details_model.dart';
import '../widgets/doctor_about_section.dart';
import '../widgets/doctor_availability_section.dart';
import '../widgets/doctor_bottom_action_bar.dart';
import '../widgets/doctor_clinic_section.dart';
import '../widgets/doctor_profile_card.dart';

/// Doctor Details Screen reproducing Figma Frame 1:2124 (390 x 844).
class DoctorDetailsView extends StatefulWidget {
  const DoctorDetailsView({
    super.key,
    this.doctor,
    this.onBack,
    this.onFavoriteToggle,
    this.onCallNow,
    this.onChat,
  });

  final DoctorDetailsModel? doctor;
  final VoidCallback? onBack;
  final ValueChanged<bool>? onFavoriteToggle;
  final VoidCallback? onCallNow;
  final VoidCallback? onChat;

  @override
  State<DoctorDetailsView> createState() => _DoctorDetailsViewState();
}

class _DoctorDetailsViewState extends State<DoctorDetailsView> {
  int _selectedDayIndex = 0;
  int? _selectedSlotIndex;
  late bool _isFavorite;

  static const List<DayScheduleItem> _defaultSchedules = [
    DayScheduleItem(
      dayLabel: 'Sat',
      slots: [
        TimeSlotItem(time: '10:00 AM', isAvailable: true),
        TimeSlotItem(time: '11:30 AM', isAvailable: false),
        TimeSlotItem(time: '1:00 PM', isAvailable: true),
        TimeSlotItem(time: '4:00 PM', isAvailable: true),
        TimeSlotItem(time: '6:30 PM', isAvailable: false),
        TimeSlotItem(time: '8:00 PM', isAvailable: true),
      ],
    ),
    DayScheduleItem(
      dayLabel: 'Sun',
      slots: [
        TimeSlotItem(time: '9:00 AM', isAvailable: true),
        TimeSlotItem(time: '11:00 AM', isAvailable: true),
        TimeSlotItem(time: '1:00 PM', isAvailable: false),
        TimeSlotItem(time: '3:30 PM', isAvailable: true),
        TimeSlotItem(time: '5:00 PM', isAvailable: false),
        TimeSlotItem(time: '7:00 PM', isAvailable: true),
      ],
    ),
    DayScheduleItem(
      dayLabel: 'Mon',
      slots: [
        TimeSlotItem(time: '10:00 AM', isAvailable: true),
        TimeSlotItem(time: '12:00 PM', isAvailable: true),
        TimeSlotItem(time: '2:00 PM', isAvailable: true),
        TimeSlotItem(time: '4:00 PM', isAvailable: false),
        TimeSlotItem(time: '6:00 PM', isAvailable: true),
        TimeSlotItem(time: '8:00 PM', isAvailable: false),
      ],
    ),
    DayScheduleItem(
      dayLabel: 'Tue',
      slots: [
        TimeSlotItem(time: '11:00 AM', isAvailable: true),
        TimeSlotItem(time: '1:30 PM', isAvailable: false),
        TimeSlotItem(time: '3:00 PM', isAvailable: true),
        TimeSlotItem(time: '5:00 PM', isAvailable: true),
        TimeSlotItem(time: '7:00 PM', isAvailable: true),
        TimeSlotItem(time: '8:30 PM', isAvailable: false),
      ],
    ),
    DayScheduleItem(
      dayLabel: 'Wed',
      slots: [
        TimeSlotItem(time: '10:00 AM', isAvailable: true),
        TimeSlotItem(time: '11:30 AM', isAvailable: true),
        TimeSlotItem(time: '1:00 PM', isAvailable: false),
        TimeSlotItem(time: '4:00 PM', isAvailable: true),
        TimeSlotItem(time: '6:30 PM', isAvailable: true),
        TimeSlotItem(time: '8:00 PM', isAvailable: false),
      ],
    ),
    DayScheduleItem(
      dayLabel: 'Thu',
      slots: [
        TimeSlotItem(time: '9:30 AM', isAvailable: true),
        TimeSlotItem(time: '11:00 AM', isAvailable: false),
        TimeSlotItem(time: '1:00 PM', isAvailable: true),
        TimeSlotItem(time: '3:30 PM', isAvailable: true),
        TimeSlotItem(time: '5:30 PM', isAvailable: true),
        TimeSlotItem(time: '7:30 PM', isAvailable: false),
      ],
    ),
  ];

  static const DoctorDetailsModel _defaultDoctor = DoctorDetailsModel(
    id: 'doc-sarah',
    name: 'Dr. Sarah Ahmed',
    specialty: 'Cardiologist',
    rating: 4.8,
    distanceKm: 10,
    yearsExperience: 2,
    biography:
        'Cardiologist with 2 years of experience in diagnosing and treating heart conditions, blood pressure, and chest pain. Focused on prevention and long-term heart health.',
    clinicName: 'Al Shifa Heart Clinic',
    assetImagePath: AppAssets.doctorSarahProfile,
    isOnline: true,
    isFavorite: false,
    schedules: _defaultSchedules,
  );

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.doctor?.isFavorite ?? _defaultDoctor.isFavorite;
  }

  void _handleBack(BuildContext context) {
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    if (widget.onFavoriteToggle != null) {
      widget.onFavoriteToggle!(_isFavorite);
    }
  }

  @override
  Widget build(BuildContext context) {
    final doctor = widget.doctor ?? _defaultDoctor;
    final schedules = doctor.schedules.isNotEmpty ? doctor.schedules : _defaultSchedules;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.textPrimary,
          ),
          onPressed: () => _handleBack(context),
        ),
        centerTitle: true,
        title: const Text(
          AppStrings.doctorProfile,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: SvgPicture.asset(
              AppAssets.icHeart,
              width: 22,
              height: 22,
              colorFilter: ColorFilter.mode(
                _isFavorite ? const Color(0xFFEF4444) : AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                children: [
                  // 1. Doctor Profile Overview Card
                  DoctorProfileCard(doctor: doctor),
                  const SizedBox(height: 24),

                  // 2. About Biography Section
                  DoctorAboutSection(biography: doctor.biography),
                  const SizedBox(height: 24),

                  // 3. Online Availability Section
                  DoctorAvailabilitySection(
                    schedules: schedules,
                    selectedDayIndex: _selectedDayIndex,
                    selectedSlotIndex: _selectedSlotIndex,
                    isAvailableNow: doctor.isOnline,
                    onDaySelected: (index) {
                      setState(() {
                        _selectedDayIndex = index;
                        _selectedSlotIndex = null;
                      });
                    },
                    onSlotSelected: (index) {
                      setState(() {
                        _selectedSlotIndex = index;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // 4. Clinic Address Section
                  DoctorClinicSection(clinicName: doctor.clinicName),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Fixed Bottom Action Bar
            DoctorBottomActionBar(
              onCallNow: widget.onCallNow,
              onChat: widget.onChat ??
                  () {
                    final conversation = ChatConversation(
                      id: 'conv_${doctor.id}',
                      doctorId: doctor.id,
                      doctorName: doctor.name,
                      doctorImage: doctor.assetImagePath ?? AppAssets.doctorSarahProfile,
                      lastMessage: 'Typing...',
                      lastMessageTime: '18:23',
                      isOnline: doctor.isOnline,
                    );
                    context.push(AppRoutes.chatDetail, extra: conversation);
                  },
            ),
          ],
        ),
      ),
    );
  }
}
