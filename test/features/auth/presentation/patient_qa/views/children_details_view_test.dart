import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/patient_qa/views/children_details_view.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/qa_choice_card.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    ValueChanged<List<ChildFormData>>? onSave,
  }) {
    return MaterialApp(
      home: ChildrenDetailsView(
        onBackPressed: onBackPressed,
        onSave: onSave,
      ),
    );
  }

  void setStandardPhoneViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(393 * 3, 852 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets(
      'ChildrenDetailsView renders header, fields, choices, and Save button matching Frame 91:2714',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Header
    expect(find.text(AppStrings.yourChildrenDetailsTitle), findsOneWidget);
    expect(find.text(AppStrings.yourChildrenDetailsSubtitle), findsOneWidget);

    // 2. Field labels
    expect(find.text(AppStrings.childFullNameLabel), findsWidgets);
    expect(find.text(AppStrings.childDateOfBirthLabel), findsOneWidget);
    expect(find.text(AppStrings.childGenderLabel), findsOneWidget);
    expect(find.text(AppStrings.stillReceivingVaccines), findsOneWidget);
    expect(find.text(AppStrings.severeOrLongTermIllness), findsOneWidget);

    // 3. Choice cards: Gender (Female, Male), Vaccines (Yes, No), Illness (Yes, No)
    expect(find.byType(QaChoiceCard), findsNWidgets(6));
    expect(find.text(AppStrings.femaleGender), findsOneWidget);
    expect(find.text(AppStrings.maleGender), findsOneWidget);
    expect(find.text(AppStrings.smokeYes), findsNWidgets(2));
    expect(find.text(AppStrings.smokeNo), findsNWidgets(2));

    // 4. Illness name not shown when severe illness is not Yes
    expect(find.text(AppStrings.illnessNameLabel), findsNothing);

    // 5. Add another child button and Save button
    expect(find.text(AppStrings.addAnotherChild), findsOneWidget);
    expect(find.widgetWithText(CustomButton, AppStrings.save), findsOneWidget);
  });

  testWidgets(
      'ChildrenDetailsView Date of Birth calculates and displays child age in years and months at end of field',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // Enter full date of birth
    final dobField = find.widgetWithText(TextField, AppStrings.datePlaceholder);
    expect(dobField, findsOneWidget);

    await tester.enterText(dobField, '12/11/2020');
    await tester.pumpAndSettle();

    // Age in years and months should now appear inside the suffix
    expect(find.textContaining('yrs'), findsOneWidget);
  });

  testWidgets(
      'Tapping Add Another Child or Save with empty fields triggers validation alert',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // Tap "+ Add Another Child" while fields are empty
    await tester.tap(find.text(AppStrings.addAnotherChild));
    await tester.pumpAndSettle();

    // Alert dialog should appear
    expect(find.text(AppStrings.emptyFieldsAlertTitle), findsOneWidget);
    expect(find.text(AppStrings.emptyFieldsAlertMessage), findsWidgets);

    // Dismiss dialog
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    // Tap Save while fields are empty
    final saveButton = find.widgetWithText(CustomButton, AppStrings.save);
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.emptyFieldsAlertTitle), findsOneWidget);

    // Dismiss dialog
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  });

  testWidgets(
      'ChildrenDetailsView allows adding another child when fields are filled, and allows removing',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // Fill child 1 details
    await tester.enterText(
        find.widgetWithText(TextField, AppStrings.childFullNameLabel),
        'Youssef Hassan');
    await tester.enterText(
        find.widgetWithText(TextField, AppStrings.datePlaceholder),
        '10/05/2018');
    await tester.tap(find.text(AppStrings.maleGender));
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeNo).first);
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeNo).last);
    await tester.pumpAndSettle();

    // Now tap "+ Add Another Child"
    await tester.tap(find.text(AppStrings.addAnotherChild));
    await tester.pumpAndSettle();

    // Child 2 is added
    expect(find.text('Child 2'), findsOneWidget);
    expect(find.byType(QaChoiceCard), findsNWidgets(12));

    // Remove Child 2
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.text('Child 2'), findsNothing);
    expect(find.byType(QaChoiceCard), findsNWidgets(6));
  });

  testWidgets(
      'ChildrenDetailsView dynamically shows Illness Name field when severe illness is Yes (Frame 91:2751)',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.illnessNameLabel), findsNothing);

    // Find the second "Yes" choice (Severe Or Long-Term Illness)
    final yesFinders = find.widgetWithText(QaChoiceCard, AppStrings.smokeYes);
    await tester.tap(yesFinders.last);
    await tester.pumpAndSettle();

    // Illness Name field is now displayed
    expect(find.text(AppStrings.illnessNameLabel), findsWidgets);

    // Enter illness name
    await tester.enterText(
        find.widgetWithText(TextField, AppStrings.illnessNameLabel), 'Asthma');
    await tester.pumpAndSettle();

    // Tap "No" for severe illness -> should hide Illness Name
    final noFinders = find.widgetWithText(QaChoiceCard, AppStrings.smokeNo);
    await tester.tap(noFinders.last);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.illnessNameLabel), findsNothing);
  });

  testWidgets('ChildrenDetailsView triggers onSave when complete and onBackPressed',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool backInvoked = false;
    List<ChildFormData>? savedData;

    await tester.pumpWidget(
      buildTestWidget(
        onBackPressed: () => backInvoked = true,
        onSave: (data) => savedData = data,
      ),
    );
    await tester.pumpAndSettle();

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backInvoked, isTrue);

    // Fill child details
    await tester.enterText(
        find.widgetWithText(TextField, AppStrings.childFullNameLabel),
        'Layla Hassan');
    await tester.enterText(
        find.widgetWithText(TextField, AppStrings.datePlaceholder),
        '15/02/2021');
    await tester.tap(find.text(AppStrings.femaleGender));
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeYes).first);
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeNo).last);
    await tester.pumpAndSettle();

    // Tap Save button
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.save));
    await tester.pumpAndSettle();

    expect(savedData, isNotNull);
    expect(savedData!.length, 1);
    expect(savedData!.first.nameController.text, 'Layla Hassan');
  });
}
