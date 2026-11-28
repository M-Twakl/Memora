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
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onNextPressed,
    VoidCallback? onSkipPressed,
    String? initialGender,
    String? initialAge,
    int initialStep = 1,
  }) {
    return MaterialApp(
      home: PatientQaView(
        onNextPressed: onNextPressed,
        onSkipPressed: onSkipPressed,
        initialGender: initialGender,
        initialAge: initialAge,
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
      'PatientQaView Step 2 renders Age input with "Years" suffix matching Frame 1:1512',
      (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget(initialStep: 2));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.whatIsYourAge), findsOneWidget);
    expect(find.text(AppStrings.ageGuidance), findsOneWidget);
    expect(find.text(AppStrings.yearsUnit), findsOneWidget);
    expect(find.text(AppStrings.agePlaceholder), findsOneWidget);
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
      'Entering valid age clears error and invokes onNextPressed successfully',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool nextInvoked = false;

    await tester.pumpWidget(
      buildTestWidget(
        initialStep: 2,
        onNextPressed: () => nextInvoked = true,
      ),
    );
    await tester.pumpAndSettle();

    // Enter valid age "28"
    await tester.enterText(find.byType(TextField), '28');
    await tester.pumpAndSettle();

    // Tap next
    await tester.tap(find.byType(CustomButton));
    await tester.pumpAndSettle();

    expect(nextInvoked, isTrue);
    expect(find.text(AppStrings.invalidAgeError), findsNothing);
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
}
