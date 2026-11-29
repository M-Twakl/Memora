import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/identity/views/uploading_photos_view.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onDonePressed,
    double? initialProgress,
    bool animateAutomatically = false,
  }) {
    return MaterialApp(
      home: UploadingPhotosView(
        onDonePressed: onDonePressed,
        initialProgress: initialProgress,
        animateAutomatically: animateAutomatically,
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
      'UploadingPhotosView renders in-progress state matching Frame 1:2065 (60%)',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(initialProgress: 0.6, animateAutomatically: false),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // 1. Cloud upload emblem
    expect(find.byType(SvgPicture), findsWidgets);

    // 2. Titles
    expect(find.text(AppStrings.uploadingYourPhotosTitle), findsOneWidget);
    expect(find.text(AppStrings.uploadingYourPhotosSubtitle), findsOneWidget);

    // 3. Progress 60%
    expect(find.text(AppStrings.sendingPhotos), findsOneWidget);
    expect(find.text('60%'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    // 4. File cards
    expect(find.text(AppStrings.frontOfId), findsOneWidget);
    expect(find.text(AppStrings.transferred), findsOneWidget);
    expect(find.text(AppStrings.backOfId), findsOneWidget);
    expect(find.text('Uploading · 80%'), findsOneWidget);
    expect(find.text(AppStrings.selfieWithYourId), findsOneWidget);
    expect(find.text(AppStrings.waiting), findsOneWidget);

    // 5. Verification disclaimer visible
    expect(find.text(AppStrings.uploadingDisclaimer), findsOneWidget);

    // 6. Bottom button in disabled Uploading... state
    expect(find.text(AppStrings.uploadingButton), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.widgetWithText(CustomButton, AppStrings.done), findsNothing);
  });

  testWidgets(
      'UploadingPhotosView renders complete state matching Frame 1:2095 (100%)',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool doneCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        initialProgress: 1.0,
        animateAutomatically: false,
        onDonePressed: () => doneCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Progress 100%
    expect(find.text('100%'), findsOneWidget);

    // All files Transferred
    expect(find.text(AppStrings.transferred), findsNWidgets(3));

    // Disclaimer hidden on 100%
    expect(find.text(AppStrings.uploadingDisclaimer), findsNothing);

    // Done button is displayed and clickable
    expect(find.widgetWithText(CustomButton, AppStrings.done), findsOneWidget);
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.done));
    await tester.pumpAndSettle();

    expect(doneCalled, isTrue);
  });
}
