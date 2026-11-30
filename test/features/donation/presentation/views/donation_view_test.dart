import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/donation/domain/models/donation_case_model.dart';
import 'package:memora/features/donation/presentation/views/donation_view.dart';
import 'package:memora/features/donation/presentation/widgets/donation_card.dart';

void main() {
  group('DonationView', () {
    testWidgets('renders Donation title and donation cards', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: DonationView(showBackButton: false),
        ),
      );

      expect(find.text(AppStrings.donation), findsOneWidget);
      expect(find.byType(DonationCard),
          findsNWidgets(DonationCaseModel.mockCases.length));
    });

    testWidgets('back button triggers onBackPressed callback', (tester) async {
      bool backTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: DonationView(
            showBackButton: true,
            onBackPressed: () => backTapped = true,
          ),
        ),
      );

      expect(find.byKey(const Key('donation_back_button')), findsOneWidget);

      await tester.tap(find.byKey(const Key('donation_back_button')));
      await tester.pump();
      expect(backTapped, isTrue);
    });

    testWidgets('toggling bookmark shows SnackBar', (tester) async {
      tester.view.physicalSize = const Size(393 * 2, 1419 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DonationView(showBackButton: false),
          ),
        ),
      );

      final firstCase = DonationCaseModel.mockCases.first;
      await tester.tap(find.byKey(Key('save_button_${firstCase.id}')));
      await tester.pump();

      expect(find.text(AppStrings.savedToBookmarks), findsOneWidget);
    });
  });
}
