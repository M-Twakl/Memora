import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/identity/views/identity_photos_uploaded_done_view.dart';
import 'package:memora/shared/widgets/custom_button.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    VoidCallback? onDonePressed,
  }) {
    return MaterialApp(
      home: IdentityPhotosUploadedDoneView(
        onBackPressed: onBackPressed,
        onDonePressed: onDonePressed,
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
      'IdentityPhotosUploadedDoneView renders all elements matching Figma Frame 1:1957',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Back button
    expect(find.byType(InkWell), findsWidgets);

    // 2. Large checkmark emblem
    expect(find.byType(SvgPicture), findsWidgets);

    // 3. Title & subtitle
    expect(find.text(AppStrings.photosUploadedTitle), findsOneWidget);
    expect(find.text(AppStrings.photosUploadedSubtitle), findsOneWidget);

    // 4. "Under review" status badge
    expect(find.text(AppStrings.underReview), findsOneWidget);

    // 5. Done button
    expect(find.widgetWithText(CustomButton, AppStrings.done), findsOneWidget);
  });

  testWidgets(
      'IdentityPhotosUploadedDoneView handles callbacks for back and done buttons',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool backCalled = false;
    bool doneCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        onBackPressed: () => backCalled = true,
        onDonePressed: () => doneCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backCalled, isTrue);

    // Tap done button
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.done));
    await tester.pumpAndSettle();
    expect(doneCalled, isTrue);
  });
}
