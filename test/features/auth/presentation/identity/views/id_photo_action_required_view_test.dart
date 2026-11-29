import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/identity/views/id_photo_action_required_view.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    VoidCallback? onRetakePhoto,
    VoidCallback? onBackToIdPhotos,
    String? customRejectionMessage,
  }) {
    return MaterialApp(
      home: IdPhotoActionRequiredView(
        onBackPressed: onBackPressed,
        onRetakePhoto: onRetakePhoto,
        onBackToIdPhotos: onBackToIdPhotos,
        customRejectionMessage: customRejectionMessage,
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
      'IdPhotoActionRequiredView renders all elements matching Figma Frame 1:2004',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Back button
    expect(find.byType(InkWell), findsWidgets);

    // 2. Scanner emblem
    expect(find.byType(SvgPicture), findsWidgets);

    // 3. Titles and badges
    expect(find.text(AppStrings.retakeYourIdPhotoTitle), findsOneWidget);
    expect(find.text(AppStrings.retakeYourIdPhotoSubtitle), findsOneWidget);
    expect(find.text(AppStrings.actionRequired), findsOneWidget);
    expect(find.text(AppStrings.idPhotoRejectedNotice), findsOneWidget);

    // 4. Guidance tips
    expect(find.text(AppStrings.tipFlatSurface), findsOneWidget);
    expect(find.text(AppStrings.tipKeepCornersVisible), findsOneWidget);
    expect(find.text(AppStrings.tipGoodLighting), findsOneWidget);

    // 5. Action buttons
    expect(find.widgetWithText(CustomButton, AppStrings.retakeIdPhotoButton),
        findsOneWidget);
    expect(find.text(AppStrings.backToIdPhotos), findsOneWidget);
  });

  testWidgets(
      'IdPhotoActionRequiredView displays custom backend rejection message if provided',
      (tester) async {
    setStandardPhoneViewport(tester);
    const customMessage = 'Card is too reflective and upper text is cut off.';

    await tester.pumpWidget(
      buildTestWidget(customRejectionMessage: customMessage),
    );
    await tester.pumpAndSettle();

    expect(find.text(customMessage), findsOneWidget);
    expect(find.text(AppStrings.idPhotoRejectedNotice), findsNothing);
  });

  testWidgets(
      'IdPhotoActionRequiredView triggers onRetakePhoto and onBackToIdPhotos callbacks',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool retakeCalled = false;
    bool backToPhotosCalled = false;
    bool backIconCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        onRetakePhoto: () => retakeCalled = true,
        onBackToIdPhotos: () => backToPhotosCalled = true,
        onBackPressed: () => backIconCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backIconCalled, isTrue);

    // Tap Retake ID Photo
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.retakeIdPhotoButton));
    await tester.pumpAndSettle();
    expect(retakeCalled, isTrue);

    // Tap Back to ID photos link
    await tester.tap(find.text(AppStrings.backToIdPhotos));
    await tester.pumpAndSettle();
    expect(backToPhotosCalled, isTrue);
  });
}
