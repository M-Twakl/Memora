import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/input_method/views/choose_input_method_view.dart';
import 'package:memora/features/auth/presentation/patient_qa/widgets/patient_qa_progress_bar.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onScanDocuments,
    VoidCallback? onTakePhoto,
    VoidCallback? onUploadFile,
    VoidCallback? onChooseFromGallery,
    VoidCallback? onAskClinicsToSend,
    VoidCallback? onSkipPressed,
    VoidCallback? onBackPressed,
  }) {
    return MaterialApp(
      home: ChooseInputMethodView(
        onScanDocuments: onScanDocuments,
        onTakePhoto: onTakePhoto,
        onUploadFile: onUploadFile,
        onChooseFromGallery: onChooseFromGallery,
        onAskClinicsToSend: onAskClinicsToSend,
        onSkipPressed: onSkipPressed,
        onBackPressed: onBackPressed,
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
      'ChooseInputMethodView renders all elements matching Figma Frame 1:1587',
      (tester) async {
    setStandardPhoneViewport(tester);
    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Header (Frame 141)
    expect(find.text(AppStrings.addPastRecordsTitle), findsOneWidget);
    expect(find.text(AppStrings.addPastRecordsSubtitle), findsOneWidget);

    // 2. Progress bar (100% full, 8/8)
    expect(find.byType(PatientQaProgressBar), findsOneWidget);

    // 3. Five action buttons (Frame 135)
    expect(find.byType(CustomButton), findsNWidgets(5));
    expect(find.widgetWithText(CustomButton, AppStrings.scanDocuments),
        findsOneWidget);
    expect(
        find.widgetWithText(CustomButton, AppStrings.takePhoto), findsOneWidget);
    expect(find.widgetWithText(CustomButton, AppStrings.uploadFile),
        findsOneWidget);
    expect(find.widgetWithText(CustomButton, AppStrings.chooseFromGallery),
        findsOneWidget);
    expect(find.widgetWithText(CustomButton, AppStrings.askClinicsToSend),
        findsOneWidget);

    // 4. Skip for now link (Frame 142)
    expect(find.text(AppStrings.skipForNow), findsOneWidget);
  });

  testWidgets('Tapping each option button triggers respective callback',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool scanClicked = false;
    bool photoClicked = false;
    bool uploadClicked = false;
    bool galleryClicked = false;
    bool clinicsClicked = false;

    await tester.pumpWidget(
      buildTestWidget(
        onScanDocuments: () => scanClicked = true,
        onTakePhoto: () => photoClicked = true,
        onUploadFile: () => uploadClicked = true,
        onChooseFromGallery: () => galleryClicked = true,
        onAskClinicsToSend: () => clinicsClicked = true,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(CustomButton, AppStrings.scanDocuments));
    await tester.pumpAndSettle();
    expect(scanClicked, isTrue);

    await tester.tap(find.widgetWithText(CustomButton, AppStrings.takePhoto));
    await tester.pumpAndSettle();
    expect(photoClicked, isTrue);

    await tester.tap(find.widgetWithText(CustomButton, AppStrings.uploadFile));
    await tester.pumpAndSettle();
    expect(uploadClicked, isTrue);

    await tester.tap(
        find.widgetWithText(CustomButton, AppStrings.chooseFromGallery));
    await tester.pumpAndSettle();
    expect(galleryClicked, isTrue);

    await tester
        .tap(find.widgetWithText(CustomButton, AppStrings.askClinicsToSend));
    await tester.pumpAndSettle();
    expect(clinicsClicked, isTrue);
  });

  testWidgets('Tapping back button triggers onBackPressed callback',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool backClicked = false;

    await tester.pumpWidget(
      buildTestWidget(
        onBackPressed: () => backClicked = true,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backClicked, isTrue);
  });

  testWidgets('Tapping Skip for now triggers onSkipPressed callback',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool skipClicked = false;

    await tester.pumpWidget(
      buildTestWidget(
        onSkipPressed: () => skipClicked = true,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.skipForNow));
    await tester.pumpAndSettle();
    expect(skipClicked, isTrue);
  });
}
