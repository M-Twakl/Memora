import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../chat/domain/models/chat_conversation_model.dart';
import '../../domain/models/map_doctor_item.dart';
import '../widgets/doctor_map_pin.dart';
import '../widgets/doctor_map_slider.dart';
import '../widgets/user_location_pin.dart';

/// Find a Doctor screen featuring map background, doctor pins, user location, and card slider.
class FindDoctorView extends StatefulWidget {
  const FindDoctorView({
    super.key,
    this.doctors,
    this.showBackButton = true,
  });

  final List<MapDoctorItem>? doctors;
  final bool showBackButton;

  @override
  State<FindDoctorView> createState() => _FindDoctorViewState();
}

class _FindDoctorViewState extends State<FindDoctorView> {
  int _selectedIndex = 0;

  static const List<MapDoctorItem> defaultDoctors = [
    MapDoctorItem(
      id: 'doc-1',
      name: 'Dr. Ahmed Hassan',
      specialty: 'Internal Medicine',
      rating: 4.8,
      distanceKm: 0.5,
      yearsExperience: 10,
      latitude: 0.16, // proportional Y on Figma 1:2572 (126 / 852)
      longitude: 0.38, // proportional X on Figma 1:2572 (149 / 393)
      assetImagePath: AppAssets.doctorAhmedHassan,
    ),
    MapDoctorItem(
      id: 'doc-2',
      name: 'Dr. Laila Fathy',
      specialty: 'General Practitioner',
      rating: 4.8,
      distanceKm: 2.5,
      yearsExperience: 4,
      latitude: 0.22, // proportional Y on Figma 1:2572 (174 / 852)
      longitude: 0.88, // proportional X on Figma 1:2572 (357 / 393)
      assetImagePath: AppAssets.doctorLailaFathy,
    ),
    MapDoctorItem(
      id: 'doc-3',
      name: 'Dr. Ahmed Sami',
      specialty: 'Internal Medicine',
      rating: 4.8,
      distanceKm: 2.5,
      yearsExperience: 2,
      latitude: 0.32,
      longitude: 0.20,
      assetImagePath: AppAssets.doctorSarahProfile,
    ),
    MapDoctorItem(
      id: 'doc-4',
      name: 'Dr. Tarek Adel',
      specialty: 'Pediatrician',
      rating: 4.8,
      distanceKm: 1.0,
      yearsExperience: 3,
      latitude: 0.42,
      longitude: 0.72,
      assetImagePath: AppAssets.doctorSarahProfile,
    ),
  ];

  late final List<MapDoctorItem> _doctors;

  @override
  void initState() {
    super.initState();
    _doctors = widget.doctors ?? defaultDoctors;
  }

  void _onDoctorSelected(int index) {
    if (index >= 0 && index < _doctors.length) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return Stack(
            children: [
              // 1. Map Background image
              Positioned.fill(
                child: Image.asset(
                  AppAssets.findDoctorMapBg,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFE8EEF5),
                    child: const Center(
                      child: Icon(
                        Icons.map_outlined,
                        size: 80,
                        color: AppColors.primarySoft,
                      ),
                    ),
                  ),
                ),
              ),

              // 2. User Location Pin (proportional X: 0.40, Y: 0.40)
              Positioned(
                left: width * 0.40,
                top: height * 0.40,
                child: const UserLocationPin(),
              ),

              // 3. Doctor Map Pins
              ...List.generate(_doctors.length, (index) {
                final doctor = _doctors[index];
                final pinLeft = width * doctor.longitude - 22;
                final pinTop = height * doctor.latitude - 30;

                return Positioned(
                  left: pinLeft.clamp(12.0, width - 56.0),
                  top: pinTop.clamp(90.0, height - 280.0),
                  child: DoctorMapPin(
                    doctor: doctor,
                    isSelected: index == _selectedIndex,
                    onTap: () => _onDoctorSelected(index),
                  ),
                );
              }),

              // 4. Top Back Button
              if (widget.showBackButton)
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 12,
                  left: 16,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      key: const Key('find_doctor_back_button'),
                      onTap: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                      },
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),

              // 5. Floating Bottom Doctor Slider (sits above floating nav bar when in main screen)
              Positioned(
                left: 0,
                right: 0,
                bottom: MediaQuery.paddingOf(context).bottom + (widget.showBackButton ? 16.0 : 92.0),
                child: DoctorMapSlider(
                  doctors: _doctors,
                  currentIndex: _selectedIndex,
                  onDoctorSelected: _onDoctorSelected,
                  onViewProfile: (doctor) => context.push(AppRoutes.doctorDetails),
                  onChat: (doctor) {
                    final conversation = ChatConversation(
                      id: 'conv_${doctor.id}',
                      doctorId: doctor.id,
                      doctorName: doctor.name,
                      doctorImage: doctor.assetImagePath ?? AppAssets.doctorSarahProfile,
                      lastMessage: 'Typing...',
                      lastMessageTime: '18:23',
                      isOnline: true,
                    );
                    context.push(AppRoutes.chatDetail, extra: conversation);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
