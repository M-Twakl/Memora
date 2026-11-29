import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/home/domain/models/doctor_card_item.dart';
import 'package:memora/features/home/presentation/views/home_loading_view.dart';
import 'package:memora/features/home/presentation/views/home_offline_view.dart';
import 'package:memora/features/home/presentation/views/home_view.dart';
import 'package:memora/features/home/presentation/widgets/doctor_card.dart';

void main() {
  group('Home Screen Widgets & Clean Architecture Tests', () {
    testWidgets('HomeView renders header, diary, categories, doctor sections, and bottom nav',
        (tester) async {
      tester.view.physicalSize = const Size(390, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: HomeView(),
        ),
      );
      await tester.pump();

      // Check header greeting
      expect(find.textContaining(AppStrings.homeHelloPrefix), findsOneWidget);
      expect(find.text(AppStrings.defaultLocation), findsOneWidget);

      // Check Finish questions banner
      expect(find.text(AppStrings.finishHealthQuestionsPrompt), findsOneWidget);

      // Check Health diary card
      expect(find.text(AppStrings.yourHealthDiary), findsOneWidget);
      expect(find.text(AppStrings.addNew), findsOneWidget);

      // Check Category Chips
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Internal Medicine'), findsWidgets);

      // Check Doctors carousels
      expect(find.text(AppStrings.lastVisitedDoctors), findsOneWidget);
      expect(find.text(AppStrings.onlineDoctors), findsOneWidget);
      expect(find.text(AppStrings.doctorsNearYou), findsOneWidget);

      // Check Cases Need Your Help
      expect(find.text(AppStrings.casesNeedYourHelp), findsOneWidget);
      expect(find.text(AppStrings.donateNow), findsOneWidget);

      // Check Bottom Nav Bar items
      expect(find.text(AppStrings.navHome), findsOneWidget);
    });

    testWidgets('DoctorCard displays rating, distance, years experience, and triggers callbacks',
        (tester) async {
      bool profileTapped = false;
      bool chatTapped = false;

      const doctor = DoctorCardItem(
        id: 'doc-1',
        name: 'Dr. Test Specialist',
        specialty: 'Neurology',
        rating: 4.9,
        distanceKm: 3.0,
        yearsExperience: 10,
        isOnline: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DoctorCard(
              doctor: doctor,
              onViewProfile: () => profileTapped = true,
              onChat: () => chatTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Dr. Test Specialist'), findsOneWidget);
      expect(find.text('Neurology'), findsOneWidget);
      expect(find.text('4.9'), findsOneWidget);
      expect(find.text('3 ${AppStrings.kmAwaySuffix}'), findsOneWidget);
      expect(find.text('10 ${AppStrings.yrsExperienceSuffix}'), findsOneWidget);

      await tester.tap(find.text(AppStrings.viewProfile));
      expect(profileTapped, isTrue);

      await tester.tap(find.byType(InkWell).last);
      expect(chatTapped, isTrue);
    });

    testWidgets('HomeLoadingView displays header and shimmer skeleton',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: HomeLoadingView(),
        ),
      );
      await tester.pump();

      expect(find.textContaining(AppStrings.homeHelloPrefix), findsOneWidget);
      expect(find.byType(HomeLoadingView), findsOneWidget);
    });

    testWidgets('HomeOfflineView displays offline diary state, retry button, and notice',
        (tester) async {
      bool retryPressed = false;

      // Use standard mobile screen bounds (390 x 844)
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        MaterialApp(
          home: HomeOfflineView(
            onRetry: () => retryPressed = true,
          ),
        ),
      );
      await tester.pump();

      expect(find.text(AppStrings.unableToLoadHomeTitle), findsOneWidget);
      expect(find.text(AppStrings.unableToLoadHomeSubtitle), findsOneWidget);
      expect(find.text(AppStrings.recommendedDoctors), findsOneWidget);
      expect(find.text(AppStrings.offlineFooterNotice), findsOneWidget);
      expect(find.text(AppStrings.addNewUnavailableOffline), findsOneWidget);

      await tester.ensureVisible(find.text(AppStrings.tryAgain));
      await tester.tap(find.text(AppStrings.tryAgain));
      expect(retryPressed, isTrue);
    });
  });
}
