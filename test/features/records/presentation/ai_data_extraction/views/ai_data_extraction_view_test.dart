import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/records/domain/models/clinic_item.dart';
import 'package:memora/features/records/presentation/ai_data_extraction/views/ai_data_extraction_view.dart';

void main() {
  const testClinics = [
    ClinicItem(
      id: '1',
      name: 'Al Shifa Medical Center',
      lastVisit: 'Last visit: Mar 2025',
    ),
    ClinicItem(
      id: '2',
      name: 'Nile Family Clinic',
      lastVisit: 'Last visit: Nov 2024',
    ),
  ];

  Widget buildTestableWidget({
    VoidCallback? onBackPressed,
    VoidCallback? onDone,
    Future<bool> Function()? sendRequestHandler,
    List<ClinicItem>? initialClinics = testClinics,
    int initialStep = 1,
  }) {
    return MaterialApp(
      home: AiDataExtractionView(
        onBackPressed: onBackPressed,
        onDone: onDone,
        sendRequestHandler: sendRequestHandler,
        initialClinics: initialClinics,
        initialStep: initialStep,
      ),
    );
  }

  group('AiDataExtractionView - Step 1: Which clinic should we ask? (Frame 91:2402 & 91:2997)', () {
    testWidgets('renders clinic list with initial selections and search bar',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.whichClinicTitle), findsOneWidget);
      expect(find.text(AppStrings.whichClinicSubtitle), findsOneWidget);
      expect(find.text('Al Shifa Medical Center'), findsOneWidget);
      expect(find.text('Nile Family Clinic'), findsOneWidget);
      expect(find.text(AppStrings.addClinicManually), findsOneWidget);

      // Next button is enabled because clinics are selected
      final nextButton = tester.widget<ElevatedButton>(
          find.widgetWithText(ElevatedButton, AppStrings.next));
      expect(nextButton.onPressed, isNotNull);
    });

    testWidgets('searching clinic filters list and shows empty search state when no match',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Enter search query that doesn't match
      await tester.enterText(find.byType(TextField), 'Riverside Clinic');
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.noClinicsFoundTitle), findsOneWidget);
      expect(find.text(AppStrings.clearSearch), findsOneWidget);
      expect(find.text('Al Shifa Medical Center'), findsNothing);

      // Tap clear search
      await tester.tap(find.text(AppStrings.clearSearch));
      await tester.pumpAndSettle();

      expect(find.text('Al Shifa Medical Center'), findsOneWidget);
      expect(find.text(AppStrings.noClinicsFoundTitle), findsNothing);
    });

    testWidgets('unselecting all clinics disables Next button',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Deselect both clinics
      await tester.tap(find.text('Al Shifa Medical Center'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Nile Family Clinic'));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.noClinicsSelectedGuidance), findsOneWidget);
      final nextButton = tester.widget<ElevatedButton>(
          find.widgetWithText(ElevatedButton, AppStrings.next));
      expect(nextButton.onPressed, isNull);
    });
  });

  group('AiDataExtractionView - Step 2: What should they send? (Frame 91:2436)', () {
    testWidgets('renders categories and date range selector',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(initialStep: 2));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.whatShouldTheySendTitle), findsOneWidget);
      expect(find.text(AppStrings.everything), findsOneWidget);
      expect(find.text(AppStrings.vaccinationRecords), findsOneWidget);
      expect(find.text(AppStrings.labResults), findsOneWidget);
      expect(find.text(AppStrings.imaging), findsOneWidget);
      expect(find.text(AppStrings.visitNotes), findsOneWidget);
      expect(find.text(AppStrings.prescriptions), findsOneWidget);

      expect(find.text(AppStrings.lastYear), findsOneWidget);
      expect(find.text(AppStrings.last5Years), findsOneWidget);
      expect(find.text(AppStrings.allTime), findsOneWidget);

      // Tap Next to advance to Step 3
      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.next));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.confirmYourDetailsTitle), findsOneWidget);
    });
  });

  group('AiDataExtractionView - Step 3: Details & Consent Validation (Frame 91:2480 & 91:2965)', () {
    testWidgets('validates invalid Full Name, invalid date of birth, invalid phone, and missing consent',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(initialStep: 3));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.confirmYourDetailsTitle), findsOneWidget);
      expect(find.text(AppStrings.sendRequest), findsOneWidget);

      // 1. Clear Full Name (to trigger enterFullName)
      final nameField = find.widgetWithText(TextField, 'Noah Hassan');
      await tester.enterText(nameField, '');

      // 2. Enter invalid date of birth e.g. 31/02/1998
      final dobField = find.widgetWithText(TextField, '15 / 04 / 1998');
      await tester.enterText(dobField, '31 / 02 / 1998');

      // 3. Enter invalid phone number e.g. 12345
      final phoneField = find.widgetWithText(TextField, '01012345678');
      await tester.enterText(phoneField, '12345');

      // 4. Uncheck consent
      await tester.tap(find.text(AppStrings.clinicConsentStatement));
      await tester.pumpAndSettle();

      // Tap Send Request
      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.sendRequest));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.enterFullName), findsWidgets);
      expect(find.text(AppStrings.enterValidDateOfBirth), findsOneWidget);
      expect(find.text(AppStrings.invalidPhoneLength), findsOneWidget);
      expect(find.text(AppStrings.giveConsentError), findsOneWidget);
    });

    testWidgets('valid data and consent advances to success step 4',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(
        initialStep: 3,
        sendRequestHandler: () async => true,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.sendRequest));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.requestSentTitle), findsOneWidget);
      expect(find.text(AppStrings.requestSentSubtitle), findsOneWidget);
      expect(find.text(AppStrings.requested), findsOneWidget);
      expect(find.text(AppStrings.received), findsOneWidget);
      expect(find.text(AppStrings.addedToYourRecord), findsOneWidget);
      expect(find.text(AppStrings.done), findsOneWidget);
    });
  });

  group('AiDataExtractionView - Step 4 & 5: Tracker & Send Failure (Frame 91:2512 & 91:3027)', () {
    testWidgets('send failure displays error state and allows retry and back to details',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(
        initialStep: 3,
        sendRequestHandler: () async => false, // simulates network failure
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.sendRequest));
      await tester.pumpAndSettle();

      // Screen displays Frame 91:3027 "Send failure"
      expect(find.text(AppStrings.requestNotSentTitle), findsOneWidget);
      expect(find.text(AppStrings.requestNotSentSubtitle), findsOneWidget);
      expect(find.text(AppStrings.yourSelectedClinics), findsOneWidget);
      expect(find.text(AppStrings.tryAgain), findsOneWidget);
      expect(find.text(AppStrings.backToDetails), findsOneWidget);

      // Tap back to details
      await tester.tap(find.text(AppStrings.backToDetails));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.confirmYourDetailsTitle), findsOneWidget);
    });

    testWidgets('tapping Done on step 4 triggers onDone callback',
        (WidgetTester tester) async {
      bool doneCalled = false;
      await tester.pumpWidget(buildTestableWidget(
        initialStep: 4,
        onDone: () => doneCalled = true,
      ));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.done), findsOneWidget);
      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.done));
      await tester.pumpAndSettle();

      expect(doneCalled, isTrue);
    });
  });
}
