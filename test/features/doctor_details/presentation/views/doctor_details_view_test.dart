import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/doctor_details/domain/models/doctor_details_model.dart';
import 'package:memora/features/doctor_details/presentation/views/doctor_details_view.dart';
import 'package:memora/features/doctor_details/presentation/widgets/doctor_about_section.dart';
import 'package:memora/features/doctor_details/presentation/widgets/doctor_availability_section.dart';
import 'package:memora/features/doctor_details/presentation/widgets/doctor_bottom_action_bar.dart';
import 'package:memora/features/doctor_details/presentation/widgets/doctor_clinic_section.dart';
import 'package:memora/features/doctor_details/presentation/widgets/doctor_profile_card.dart';

void main() {
  const testDoctor = DoctorDetailsModel(
    id: 'doc-1',
    name: 'Dr. Sarah Ahmed',
    specialty: 'Cardiologist',
    rating: 4.8,
    distanceKm: 10,
    yearsExperience: 2,
    biography: 'Cardiologist with 2 years of experience in diagnosing heart conditions.',
    clinicName: 'Al Shifa Heart Clinic',
    isOnline: true,
    schedules: [
      DayScheduleItem(
        dayLabel: 'Sat',
        slots: [
          TimeSlotItem(time: '10:00 AM', isAvailable: true),
          TimeSlotItem(time: '11:30 AM', isAvailable: false),
        ],
      ),
      DayScheduleItem(
        dayLabel: 'Sun',
        slots: [
          TimeSlotItem(time: '1:00 PM', isAvailable: true),
        ],
      ),
    ],
  );

  group('Doctor Details Screen & Clean Architecture Tests', () {
    testWidgets('DoctorDetailsView renders all sections matching Figma Frame 1:2124',
        (tester) async {
      tester.view.physicalSize = const Size(390, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: DoctorDetailsView(doctor: testDoctor),
        ),
      );
      await tester.pump();

      // AppBar title
      expect(find.text(AppStrings.doctorProfile), findsOneWidget);

      // Profile Card
      expect(find.byType(DoctorProfileCard), findsOneWidget);
      expect(find.text('Dr. Sarah Ahmed'), findsOneWidget);
      expect(find.text('Cardiologist'), findsOneWidget);
      expect(find.text('4.8'), findsOneWidget);
      expect(find.text('10 ${AppStrings.kmAwaySuffix}'), findsOneWidget);
      expect(find.text('2 ${AppStrings.yrsExperienceSuffix}'), findsOneWidget);

      // About Section
      expect(find.byType(DoctorAboutSection), findsOneWidget);
      expect(find.text(AppStrings.about), findsOneWidget);
      expect(find.textContaining('Cardiologist with 2 years'), findsOneWidget);

      // Online Availability Section
      expect(find.byType(DoctorAvailabilitySection), findsOneWidget);
      expect(find.text(AppStrings.onlineAvailability), findsOneWidget);
      expect(find.text(AppStrings.availableNow), findsOneWidget);
      expect(find.text('Sat'), findsOneWidget);
      expect(find.text('Sun'), findsOneWidget);
      expect(find.text('10:00 AM'), findsOneWidget);
      expect(find.text('11:30 AM'), findsOneWidget);

      // Clinic Address Section
      expect(find.byType(DoctorClinicSection), findsOneWidget);
      expect(find.text(AppStrings.clinicAddress), findsOneWidget);
      expect(find.text('Al Shifa Heart Clinic'), findsOneWidget);

      // Bottom Bar
      expect(find.byType(DoctorBottomActionBar), findsOneWidget);
      expect(find.text(AppStrings.callNow), findsOneWidget);
    });

    testWidgets('DoctorDetailsView handles callbacks: call now, chat, favorite toggle, and back',
        (tester) async {
      bool callTapped = false;
      bool chatTapped = false;
      bool? favState;
      bool backTapped = false;

      tester.view.physicalSize = const Size(390, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        MaterialApp(
          home: DoctorDetailsView(
            doctor: testDoctor,
            onCallNow: () => callTapped = true,
            onChat: () => chatTapped = true,
            onFavoriteToggle: (val) => favState = val,
            onBack: () => backTapped = true,
          ),
        ),
      );
      await tester.pump();

      // Tap Call Now
      await tester.tap(find.text(AppStrings.callNow));
      expect(callTapped, isTrue);

      // Tap Chat (inside DoctorBottomActionBar)
      final chatButtonFinder = find.byKey(const Key('doctor_chat_button'));
      await tester.tap(chatButtonFinder);
      expect(chatTapped, isTrue);

      // Tap Favorite in AppBar
      final heartFinder = find.byType(IconButton).last;
      await tester.tap(heartFinder);
      expect(favState, isTrue);

      // Tap Back in AppBar
      final backFinder = find.byType(IconButton).first;
      await tester.tap(backFinder);
      expect(backTapped, isTrue);
    });

    testWidgets('DoctorAvailabilitySection allows selecting a day and time slot',
        (tester) async {
      int selectedDay = 0;
      int? selectedSlot;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return DoctorAvailabilitySection(
                  schedules: testDoctor.schedules,
                  selectedDayIndex: selectedDay,
                  selectedSlotIndex: selectedSlot,
                  onDaySelected: (day) => setState(() => selectedDay = day),
                  onSlotSelected: (slot) => setState(() => selectedSlot = slot),
                );
              },
            ),
          ),
        ),
      );
      await tester.pump();

      // Tap on Sun
      await tester.tap(find.text('Sun'));
      await tester.pump();
      expect(selectedDay, 1);
      expect(find.text('1:00 PM'), findsOneWidget);

      // Tap on 1:00 PM
      await tester.tap(find.text('1:00 PM'));
      await tester.pump();
      expect(selectedSlot, 0);
    });
  });
}
