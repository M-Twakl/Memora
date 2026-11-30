import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/find_doctor/domain/models/map_doctor_item.dart';
import 'package:memora/features/find_doctor/presentation/views/find_doctor_view.dart';
import 'package:memora/features/find_doctor/presentation/widgets/doctor_map_pin.dart';
import 'package:memora/features/find_doctor/presentation/widgets/map_doctor_card.dart';
import 'package:memora/features/find_doctor/presentation/widgets/user_location_pin.dart';

void main() {
  group('FindDoctorView and Widgets Tests', () {
    const testDoctors = [
      MapDoctorItem(
        id: 'doc-1',
        name: 'Dr. Ahmed Hassan',
        specialty: 'Internal Medicine',
        rating: 4.8,
        distanceKm: 0.5,
        yearsExperience: 10,
        latitude: 0.16,
        longitude: 0.38,
      ),
      MapDoctorItem(
        id: 'doc-2',
        name: 'Dr. Laila Fathy',
        specialty: 'General Practitioner',
        rating: 4.9,
        distanceKm: 2.5,
        yearsExperience: 4,
        latitude: 0.22,
        longitude: 0.88,
      ),
    ];

    testWidgets('FindDoctorView renders map, pins, user location, and doctor card slider',
        (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: FindDoctorView(
            doctors: testDoctors,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verify UserLocationPin is rendered
      expect(find.byType(UserLocationPin), findsOneWidget);

      // Verify DoctorMapPins are rendered
      expect(find.byType(DoctorMapPin), findsNWidgets(testDoctors.length));

      // Verify active doctor card
      expect(find.text('Dr. Ahmed Hassan'), findsWidgets);
      expect(find.text('Internal Medicine'), findsWidgets);
      expect(find.text(AppStrings.viewProfile), findsWidgets);

      // Verify top back button
      expect(find.byKey(const Key('find_doctor_back_button')), findsOneWidget);
    });

    testWidgets('Tapping a DoctorMapPin selects the doctor and updates slider',
        (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: FindDoctorView(
            doctors: testDoctors,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap the second doctor pin
      final pin2 = find.byType(DoctorMapPin).at(1);
      await tester.tap(pin2);
      await tester.pumpAndSettle();

      // Second doctor details should be visible
      expect(find.text('Dr. Laila Fathy'), findsWidgets);
      expect(find.text('General Practitioner'), findsWidgets);
    });

    testWidgets('MapDoctorCard triggers onViewProfile and onChat callbacks',
        (tester) async {
      bool viewProfileTapped = false;
      bool chatTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MapDoctorCard(
              doctor: testDoctors.first,
              onViewProfile: () => viewProfileTapped = true,
              onChat: () => chatTapped = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap View Profile
      await tester.tap(find.text(AppStrings.viewProfile));
      await tester.pumpAndSettle();
      expect(viewProfileTapped, isTrue);

      // Tap Chat button
      await tester.tap(find.byKey(const Key('doctor_card_chat_button')));
      await tester.pumpAndSettle();
      expect(chatTapped, isTrue);
    });
  });
}
