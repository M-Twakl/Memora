import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/donation/domain/models/donation_case_model.dart';
import 'package:memora/features/donation/presentation/widgets/donation_card.dart';

void main() {
  group('DonationCard', () {
    testWidgets('renders description, poster image, and buttons',
        (tester) async {
      final caseItem = DonationCaseModel.mockCases.first;
      bool donated = false;
      bool? bookmarked;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DonationCard(
                caseItem: caseItem,
                onDonateNow: () => donated = true,
                onBookmarkToggle: (val) => bookmarked = val,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(DonationCard), findsOneWidget);
      expect(find.text(AppStrings.donateNow), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);

      // Tap Donate Now
      await tester.tap(find.byKey(Key('donate_now_button_${caseItem.id}')));
      await tester.pump();
      expect(donated, isTrue);

      // Tap Bookmark
      await tester.tap(find.byKey(Key('save_button_${caseItem.id}')));
      await tester.pump();
      expect(bookmarked, isTrue);
    });

    testWidgets('tapping See More expands text', (tester) async {
      final caseItem = DonationCaseModel.mockCases.first;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DonationCard(caseItem: caseItem),
            ),
          ),
        ),
      );

      // Tap See More
      await tester.tap(find.byKey(const Key('donation_description_gesture')));
      await tester.pump();

      final richText = tester.widget<RichText>(find.byType(RichText).first);
      expect(richText.text.toPlainText(), contains(AppStrings.seeLess.trim()));
    });
  });
}
