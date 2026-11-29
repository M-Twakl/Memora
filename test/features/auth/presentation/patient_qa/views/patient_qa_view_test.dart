import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/features/auth/presentation/patient_qa/views/patient_qa_view.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/patient_qa_header.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/patient_qa_icon_badge.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/patient_qa_progress_bar.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/qa_age_input_field.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/qa_choice_card.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/qa_specify_input_field.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onNextPressed,
    VoidCallback? onSkipPressed,
    VoidCallback? onAddChildrenNow,
    VoidCallback? onMaybeLater,
    String? initialGender,
    String? initialAge,
    String? initialSmokingStatus,
    String? initialMedicationsStatus,
    String? initialMedicationsText,
    String? initialChronicDiseasesStatus,
    String? initialChronicDiseasesText,
    String? initialMaritalStatus,
    String? initialFamilyGeneticHistory,
    String? initialHasChildren,
    int initialStep = 1,
  }) {
    return MaterialApp(
      home: PatientQaView(
        onNextPressed: onNextPressed,
        onSkipPressed: onSkipPressed,
        onAddChildrenNow: onAddChildrenNow,
        onMaybeLater: onMaybeLater,
        initialGender: initialGender,
        initialAge: initialAge,
        initialSmokingStatus: initialSmokingStatus,
        initialMedicationsStatus: initialMedicationsStatus,
        initialMedicationsText: initialMedicationsText,
        initialChronicDiseasesStatus: initialChronicDiseasesStatus,
        initialChronicDiseasesText: initialChronicDiseasesText,
        initialMaritalStatus: initialMaritalStatus,
        initialFamilyGeneticHistory: initialFamilyGeneticHistory,
        initialHasChildren: initialHasChildren,
        initialStep: initialStep,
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
      'PatientQaView Step 1 renders gender choices and navigates to Step 2 upon next',
      (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Header & Progress Bar
    expect(find.byType(PatientQaHeader), findsOneWidget);
    expect(find.text(AppStrings.qaMainTitle), findsOneWidget);
    expect(find.byType(PatientQaProgressBar), findsOneWidget);

    // 2. Question Badge & Title
    expect(find.byType(PatientQaIconBadge), findsOneWidget);
    expect(find.text(AppStrings.whatIsYourGender), findsOneWidget);

    // 3. Choice cards: Female & Male
    expect(find.byType(QaChoiceCard), findsNWidgets(2));
    expect(find.text(AppStrings.femaleGender), findsOneWidget);
    expect(find.text(AppStrings.maleGender), findsOneWidget);

    // 4. Next button initially disabled
    var button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);

    // 5. Select Female and tap next -> transitions to Step 2
    await tester.tap(find.text(AppStrings.femaleGender));
    await tester.pumpAndSettle();

    button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.primaryBlue);

    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    // Step 2 is now rendered
    expect(find.text(AppStrings.whatIsYourAge), findsOneWidget);
    expect(find.text(AppStrings.ageGuidance), findsOneWidget);
    expect(find.byType(QaAgeInputField), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 2 renders Age input with number hint and Years suffix',
      (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 2));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.whatIsYourAge), findsOneWidget);
    expect(find.text(AppStrings.ageGuidance), findsOneWidget);
    expect(find.text(AppStrings.ageNumberHint), findsOneWidget);
    expect(find.text(AppStrings.yearsUnit), findsOneWidget);
    expect(find.byType(QaAgeInputField), findsOneWidget);
  });

  testWidgets(
      'Entering invalid age displays error message matching Figma Frame 1:1710 (" Invalid age")',
      (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 2));
    await tester.pumpAndSettle();

    // Enter negative age "-2" as in Figma Frame 1:1730
    await tester.enterText(find.byType(TextField), '-2');
    await tester.pumpAndSettle();

    // Tap next
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    // Exact error text from Figma Frame 1:1732 should appear
    expect(find.text(AppStrings.invalidAgeError), findsOneWidget);

    // Next button should be disabled
    final button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);
  });

  testWidgets(
      'Entering valid age clears error and advances to Step 3 (Smoking)',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 2,
      ),
    );
    await tester.pumpAndSettle();

    // Enter valid age "28"
    await tester.enterText(find.byType(TextField), '28');
    await tester.pumpAndSettle();

    // Tap next
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    // Advances to Step 3: Smoking
    expect(find.text(AppStrings.doYouSmoke), findsOneWidget);
    expect(find.text(AppStrings.smokingGuidance), findsOneWidget);
    expect(find.byType(QaChoiceCard), findsNWidgets(3));
  });

  testWidgets('Back button on Step 2 navigates back to Step 1', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 2));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.whatIsYourAge), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 1
    expect(find.text(AppStrings.whatIsYourGender), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 3 renders smoking choices and advances to Step 4',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 3,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Title & Guidance
    expect(find.text(AppStrings.doYouSmoke), findsOneWidget);
    expect(find.text(AppStrings.smokingGuidance), findsOneWidget);

    // 2. Three options
    expect(find.byType(QaChoiceCard), findsNWidgets(3));
    expect(find.text(AppStrings.smokeYes), findsOneWidget);
    expect(find.text(AppStrings.smokeNo), findsOneWidget);
    expect(find.text(AppStrings.smokeFormer), findsOneWidget);

    // 3. Next button initially disabled
    var button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);

    // 4. Select "No"
    await tester.tap(find.text(AppStrings.smokeNo));
    await tester.pumpAndSettle();

    button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.primaryBlue);

    // 5. Tap Next -> advances to Step 4 (Medications)
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.areYouTakingMedications), findsOneWidget);
    expect(find.text(AppStrings.medicationsGuidance), findsOneWidget);
  });

  testWidgets('Back button on Step 3 navigates back to Step 2', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 3));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouSmoke), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 2
    expect(find.text(AppStrings.whatIsYourAge), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 4 renders medications choices and advances to Step 5',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 4,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Question Title & Guidance
    expect(find.text(AppStrings.areYouTakingMedications), findsOneWidget);
    expect(find.text(AppStrings.medicationsGuidance), findsOneWidget);

    // 2. Yes & No cards in Row
    expect(find.byType(QaChoiceCard), findsNWidgets(2));
    expect(find.text(AppStrings.smokeYes), findsOneWidget);
    expect(find.text(AppStrings.smokeNo), findsOneWidget);

    // 3. Medications specify field
    expect(find.byType(QaSpecifyInputField), findsOneWidget);
    expect(find.text(AppStrings.specifyPlaceholder), findsOneWidget);

    // 4. Next button initially disabled
    var button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);

    // 5. Select "Yes" and enter medication name
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeYes));
    await tester.pumpAndSettle();

    button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.primaryBlue);

    await tester.enterText(
        find.byType(TextField), 'Metformin 500mg daily');
    await tester.pumpAndSettle();

    // 6. Tap Next -> advances to Step 5
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChronicDiseases), findsOneWidget);
    expect(find.text(AppStrings.chronicDiseasesGuidance), findsOneWidget);
  });

  testWidgets('Back button on Step 4 navigates back to Step 3', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 4));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.areYouTakingMedications), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 3
    expect(find.text(AppStrings.doYouSmoke), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 5 renders chronic diseases choices and advances to Step 6',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 5,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Question Title & Guidance
    expect(find.text(AppStrings.doYouHaveChronicDiseases), findsOneWidget);
    expect(find.text(AppStrings.chronicDiseasesGuidance), findsOneWidget);

    // 2. Yes & No cards in Row
    expect(find.byType(QaChoiceCard), findsNWidgets(2));
    expect(find.text(AppStrings.smokeYes), findsOneWidget);
    expect(find.text(AppStrings.smokeNo), findsOneWidget);

    // 3. Specify field
    expect(find.byType(QaSpecifyInputField), findsOneWidget);
    expect(find.text(AppStrings.specifyPlaceholder), findsOneWidget);

    // 4. Next button initially disabled
    var button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);

    // 5. Select "No"
    await tester.tap(find.widgetWithText(QaChoiceCard, AppStrings.smokeNo));
    await tester.pumpAndSettle();

    button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.primaryBlue);

    // 6. Tap Next -> advances to Step 6 (Family genetic history)
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.familyGeneticHistory), findsOneWidget);
  });

  testWidgets('Back button on Step 5 navigates back to Step 4', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 5));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChronicDiseases), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 4
    expect(find.text(AppStrings.areYouTakingMedications), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 6 renders genetic diseases choices matching Frame 91:2792 and advances to Step 7',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 6,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Title & Guidance
    expect(find.text(AppStrings.familyGeneticHistory), findsOneWidget);
    expect(find.text(AppStrings.familyGeneticHistoryGuidance), findsOneWidget);

    // 2. Choices: Yes, No, Not Sure
    expect(find.byType(QaChoiceCard), findsNWidgets(3));
    expect(find.text(AppStrings.smokeYes), findsOneWidget);
    expect(find.text(AppStrings.smokeNo), findsOneWidget);
    expect(find.text(AppStrings.notSure), findsOneWidget);

    // 3. Next button initially disabled
    var button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.disabledButton);

    // 4. Select "Not Sure"
    await tester.tap(find.text(AppStrings.notSure));
    await tester.pumpAndSettle();

    button = tester.widget<CustomButton>(find.byType(CustomButton));
    expect(button.backgroundColor, AppColors.primaryBlue);

    // 5. Tap Next -> advances to Step 7 (Marital status)
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.areYouMarried), findsOneWidget);
  });

  testWidgets('Back button on Step 6 navigates back to Step 5', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 6));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.familyGeneticHistory), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 5
    expect(find.text(AppStrings.doYouHaveChronicDiseases), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 7: answering No to Are you married finishes flow and does not show children question',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool flowFinished = false;

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 7,
        onNextPressed: () => flowFinished = true,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Title
    expect(find.text(AppStrings.areYouMarried), findsOneWidget);

    // 2. Choices: Yes, No
    expect(find.byType(QaChoiceCard), findsNWidgets(2));
    expect(find.text(AppStrings.smokeYes), findsOneWidget);
    expect(find.text(AppStrings.smokeNo), findsOneWidget);

    // 3. Select "No"
    await tester.tap(find.text(AppStrings.smokeNo));
    await tester.pumpAndSettle();

    // 4. Tap Next -> finishes flow, children question is NOT displayed
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(flowFinished, isTrue);
    expect(find.text(AppStrings.doYouHaveChildren), findsNothing);
  });

  testWidgets(
      'PatientQaView Step 7: answering Yes to Are you married advances to Step 8 (Children)',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 7,
      ),
    );
    await tester.pumpAndSettle();

    // Select "Yes"
    await tester.tap(find.text(AppStrings.smokeYes));
    await tester.pumpAndSettle();

    // Tap Next -> advances to Step 8
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChildren), findsOneWidget);
  });

  testWidgets('Back button on Step 7 navigates back to Step 6', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 7));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.areYouMarried), findsOneWidget);

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Should return to Step 6
    expect(find.text(AppStrings.familyGeneticHistory), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 8: selecting No and tapping Next finishes flow',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool nextInvoked = false;

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 8,
        onNextPressed: () => nextInvoked = true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChildren), findsOneWidget);
    expect(find.byType(QaChoiceCard), findsNWidgets(2));

    // Select No
    await tester.tap(find.text(AppStrings.smokeNo));
    await tester.pumpAndSettle();

    // Tap Next
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(nextInvoked, isTrue);
  });

  testWidgets(
      'PatientQaView Step 8: selecting Yes and tapping Next advances to Step 9',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 8,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChildren), findsOneWidget);

    // Select Yes
    await tester.tap(find.text(AppStrings.smokeYes));
    await tester.pumpAndSettle();

    // Tap Next
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    // Advances to Step 9
    expect(find.text(AppStrings.wouldYouLikeToAddChildren), findsOneWidget);
    expect(find.text(AppStrings.addNow), findsOneWidget);
    expect(find.text(AppStrings.maybeLater), findsOneWidget);
  });

  testWidgets('Back button on Step 8 navigates back to Step 7', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 8));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChildren), findsOneWidget);

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.areYouMarried), findsOneWidget);
  });

  testWidgets(
      'PatientQaView Step 9: tapping Add Now calls onAddChildrenNow and Maybe Later calls onMaybeLater',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool addNowCalled = false;
    bool maybeLaterCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 9,
        onAddChildrenNow: () => addNowCalled = true,
        onMaybeLater: () => maybeLaterCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.wouldYouLikeToAddChildren), findsOneWidget);

    // Tap Add Now
    await tester.tap(find.text(AppStrings.addNow));
    await tester.pumpAndSettle();
    expect(addNowCalled, isTrue);

    // Tap Maybe Later
    await tester.tap(find.text(AppStrings.maybeLater));
    await tester.pumpAndSettle();
    expect(maybeLaterCalled, isTrue);
  });

  testWidgets('Back button on Step 9 navigates back to Step 8', (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 9));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.wouldYouLikeToAddChildren), findsOneWidget);

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.doYouHaveChildren), findsOneWidget);
  });
}
