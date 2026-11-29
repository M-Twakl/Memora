import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/records/presentation/input_method/views/choose_input_method_view.dart';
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
    Future<List<XFile>?> Function()? galleryPickerHandler,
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
        galleryPickerHandler: galleryPickerHandler,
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

    // 1. Back button
    expect(find.byType(InkWell), findsWidgets);

    // 2. Section Header
    expect(find.text(AppStrings.addPastRecordsTitle), findsOneWidget);
    expect(find.text(AppStrings.addPastRecordsSubtitle), findsOneWidget);

    // 3. 5 Action Buttons
    expect(find.byType(CustomButton), findsNWidgets(5));
    expect(find.text(AppStrings.scanDocuments), findsOneWidget);
    expect(find.text(AppStrings.takePhoto), findsOneWidget);
    expect(find.text(AppStrings.uploadFile), findsOneWidget);
    expect(find.text(AppStrings.chooseFromGallery), findsOneWidget);
    expect(find.text(AppStrings.askClinicsToSend), findsOneWidget);

    // 4. Skip for now link
    expect(find.text(AppStrings.skipForNow), findsOneWidget);
  });

  testWidgets('Triggering buttons calls respective callbacks', (tester) async {
    setStandardPhoneViewport(tester);

    bool scanCalled = false;
    bool photoCalled = false;
    bool uploadCalled = false;
    bool galleryCalled = false;
    bool clinicsCalled = false;
    bool skipCalled = false;
    bool backCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        onScanDocuments: () => scanCalled = true,
        onTakePhoto: () => photoCalled = true,
        onUploadFile: () => uploadCalled = true,
        onChooseFromGallery: () => galleryCalled = true,
        onAskClinicsToSend: () => clinicsCalled = true,
        onSkipPressed: () => skipCalled = true,
        onBackPressed: () => backCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Tap Scan
    await tester.tap(find.text(AppStrings.scanDocuments));
    await tester.pumpAndSettle();
    expect(scanCalled, isTrue);

    // Tap Photo
    await tester.tap(find.text(AppStrings.takePhoto));
    await tester.pumpAndSettle();
    expect(photoCalled, isTrue);

    // Tap Upload
    await tester.tap(find.text(AppStrings.uploadFile));
    await tester.pumpAndSettle();
    expect(uploadCalled, isTrue);

    // Tap Gallery
    await tester.tap(find.text(AppStrings.chooseFromGallery));
    await tester.pumpAndSettle();
    expect(galleryCalled, isTrue);

    // Tap Clinics
    await tester.tap(find.text(AppStrings.askClinicsToSend));
    await tester.pumpAndSettle();
    expect(clinicsCalled, isTrue);

    // Tap Skip
    await tester.tap(find.text(AppStrings.skipForNow));
    await tester.pumpAndSettle();
    expect(skipCalled, isTrue);

    // Tap Back
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backCalled, isTrue);
  });

  testWidgets('Triggering gallery selection invokes galleryPickerHandler', (tester) async {
    setStandardPhoneViewport(tester);

    bool galleryPicked = false;
    await tester.pumpWidget(
      buildTestWidget(
        galleryPickerHandler: () async {
          galleryPicked = true;
          return [XFile('/test/image.jpg')];
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.chooseFromGallery));
    await tester.pumpAndSettle();

    expect(galleryPicked, isTrue);
  });
}
