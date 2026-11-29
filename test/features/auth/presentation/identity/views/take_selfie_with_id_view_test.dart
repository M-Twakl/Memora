import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/identity/views/take_selfie_with_id_view.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    ValueChanged<XFile?>? onAuthenticate,
    Future<XFile?> Function(ImageSource source)? imagePickerHandler,
    XFile? initialSelfie,
  }) {
    return MaterialApp(
      home: TakeSelfieWithIdView(
        onBackPressed: onBackPressed,
        onAuthenticate: onAuthenticate,
        imagePickerHandler: imagePickerHandler,
        initialSelfie: initialSelfie,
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
      'TakeSelfieWithIdView renders all elements matching Figma Frame 1:2030',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Back button
    expect(find.byType(SvgPicture), findsWidgets);

    // 2. Titles and instructions
    expect(find.text(AppStrings.takeSelfieWithIdTitle), findsOneWidget);
    expect(find.text(AppStrings.takeSelfieWithIdSubtitle), findsOneWidget);

    // 3. Upload Box initial state
    expect(find.text(AppStrings.selfieWithYourId), findsOneWidget);
    expect(find.text(AppStrings.tapToUploadPhoto), findsOneWidget);

    // 4. Guidance checklist
    expect(find.text(AppStrings.tipLookStraight), findsOneWidget);
    expect(find.text(AppStrings.tipKeepIdVisible), findsOneWidget);
    expect(find.text(AppStrings.tipUseGoodLighting), findsOneWidget);

    // 5. Authenticate button
    expect(find.widgetWithText(CustomButton, AppStrings.authenticate),
        findsOneWidget);
  });

  testWidgets(
      'TakeSelfieWithIdView shows error if authenticate is tapped without selfie',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.selfieRequired), findsNothing);

    // Tap authenticate button
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.authenticate));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.selfieRequired), findsOneWidget);
  });

  testWidgets(
      'TakeSelfieWithIdView triggers picker and calls onAuthenticate with image',
      (tester) async {
    setStandardPhoneViewport(tester);
    XFile? authenticatedFile;
    ImageSource? pickedSource;

    await tester.pumpWidget(
      buildTestWidget(
        imagePickerHandler: (source) async {
          pickedSource = source;
          return XFile('/dummy/selfie.jpg');
        },
        onAuthenticate: (file) => authenticatedFile = file,
      ),
    );
    await tester.pumpAndSettle();

    // Tap upload area
    await tester.tap(find.text(AppStrings.tapToUploadPhoto));
    await tester.pumpAndSettle();

    expect(pickedSource, ImageSource.gallery);
    expect(find.text(AppStrings.selfieAdded), findsOneWidget);
    expect(find.text(AppStrings.replacePhoto), findsOneWidget);

    // Tap authenticate
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.authenticate));
    await tester.pumpAndSettle();

    expect(authenticatedFile, isNotNull);
    expect(authenticatedFile!.path, '/dummy/selfie.jpg');
  });

  testWidgets('TakeSelfieWithIdView triggers onBackPressed', (tester) async {
    setStandardPhoneViewport(tester);
    bool backCalled = false;

    await tester.pumpWidget(
      buildTestWidget(onBackPressed: () => backCalled = true),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(backCalled, isTrue);
  });
}
