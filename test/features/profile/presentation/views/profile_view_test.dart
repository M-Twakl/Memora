import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/profile/presentation/views/profile_view.dart';
import 'package:memora/features/profile/presentation/widgets/profile_header.dart';
import 'package:memora/features/profile/presentation/widgets/profile_menu_group.dart';
import 'package:memora/features/profile/presentation/widgets/profile_menu_item_tile.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: child,
    );
  }

  group('ProfileView Widget Tests', () {
    testWidgets('renders centered title, header, and all 7 menu groups',
        (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget(const ProfileView()));
      await tester.pumpAndSettle();

      // Top title
      expect(find.text(AppStrings.profile), findsOneWidget);

      // Header
      expect(find.byType(ProfileHeader), findsOneWidget);
      expect(find.text(AppStrings.defaultProfileUserName), findsOneWidget);

      // Groups
      expect(find.byType(ProfileMenuGroup), findsNWidgets(7));
      expect(find.byType(ProfileMenuItemTile), findsNWidgets(19));

      // Key item titles
      expect(find.text(AppStrings.editProfile), findsOneWidget);
      expect(find.text(AppStrings.donation), findsOneWidget);
      expect(find.text(AppStrings.medicalHistory), findsOneWidget);
      expect(find.text(AppStrings.accountInformation), findsOneWidget);
      expect(find.text(AppStrings.changePassword), findsOneWidget);
      expect(find.text(AppStrings.deleteAccount), findsOneWidget);
      expect(find.text(AppStrings.notifications), findsOneWidget);
      expect(find.text(AppStrings.language), findsOneWidget);
      expect(find.text(AppStrings.darkMode), findsOneWidget);
      expect(find.text(AppStrings.locationSettings), findsOneWidget);
      expect(find.text(AppStrings.privacySettings), findsOneWidget);
      expect(find.text(AppStrings.contactUs), findsOneWidget);
      expect(find.text(AppStrings.faqs), findsOneWidget);
      expect(find.text(AppStrings.reportAProblem), findsOneWidget);
      expect(find.text(AppStrings.privacyPolicy), findsOneWidget);
      expect(find.text(AppStrings.termsAndConditions), findsOneWidget);
      expect(find.text(AppStrings.aboutUs), findsOneWidget);
      expect(find.text(AppStrings.appVersion), findsOneWidget);
      expect(find.text(AppStrings.defaultAppVersion), findsOneWidget);
      expect(find.text(AppStrings.logOut), findsOneWidget);
    });

    testWidgets('does not show back button by default when showBackButton is false',
        (tester) async {
      await tester.pumpWidget(buildTestableWidget(const ProfileView(
        showBackButton: false,
      )));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsNothing);
    });

    testWidgets('shows back button and triggers callback when showBackButton is true',
        (tester) async {
      bool backTapped = false;
      await tester.pumpWidget(buildTestableWidget(ProfileView(
        showBackButton: true,
        onBackTap: () {
          backTapped = true;
        },
      )));
      await tester.pumpAndSettle();

      final backButton = find.byIcon(Icons.arrow_back_ios_new_rounded);
      expect(backButton, findsOneWidget);

      await tester.tap(backButton);
      await tester.pumpAndSettle();

      expect(backTapped, isTrue);
    });

    testWidgets('triggers callbacks for menu item taps', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      bool editTapped = false;
      bool logoutTapped = false;

      await tester.pumpWidget(buildTestableWidget(ProfileView(
        onEditProfileTap: () => editTapped = true,
        onLogoutTap: () => logoutTapped = true,
      )));
      await tester.pumpAndSettle();

      // Tap Edit Profile
      await tester.tap(find.text(AppStrings.editProfile));
      await tester.pumpAndSettle();
      expect(editTapped, isTrue);

      // Tap Logout
      await tester.tap(find.text(AppStrings.logOut));
      await tester.pumpAndSettle();
      expect(logoutTapped, isTrue);
    });
  });
}
