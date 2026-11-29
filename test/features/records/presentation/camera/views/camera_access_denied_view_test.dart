import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/records/presentation/camera/views/camera_access_denied_view.dart';
import 'package:memora/shared/widgets/custom_button.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    VoidCallback? onOpenSettings,
    VoidCallback? onUploadFileInstead,
    VoidCallback? onPermissionGranted,
    Future<PermissionStatus> Function()? checkPermissionStatus,
  }) {
    return MaterialApp(
      home: CameraAccessDeniedView(
        onBackPressed: onBackPressed,
        onOpenSettings: onOpenSettings,
        onUploadFileInstead: onUploadFileInstead,
        onPermissionGranted: onPermissionGranted,
        checkPermissionStatus: checkPermissionStatus,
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
      'CameraAccessDeniedView renders header, camera-off symbol, titles, guidance, and actions matching Frame 91:3084',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // 1. Header ("Scan documents" + back button)
    expect(find.text(AppStrings.scanDocuments), findsOneWidget);
    expect(find.byType(InkWell), findsWidgets);

    // 2. Camera-off symbol
    expect(find.byType(SvgPicture), findsWidgets);

    // 3. Titles & Supporting text
    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);
    expect(find.text(AppStrings.cameraAccessOffSupporting), findsOneWidget);

    // 4. Guidance
    expect(find.text(AppStrings.settingsGuidance), findsOneWidget);
    expect(find.text(AppStrings.uploadFileGuidance), findsOneWidget);

    // 5. Actions
    expect(find.widgetWithText(CustomButton, AppStrings.openSettings), findsOneWidget);
    expect(find.text(AppStrings.uploadFileInstead), findsOneWidget);
  });

  testWidgets(
      'CameraAccessDeniedView triggers callbacks on button interactions',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool backCalled = false;
    bool settingsCalled = false;
    bool uploadCalled = false;

    await tester.pumpWidget(
      buildTestWidget(
        onBackPressed: () => backCalled = true,
        onOpenSettings: () => settingsCalled = true,
        onUploadFileInstead: () => uploadCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backCalled, isTrue);

    // Tap Open Settings
    await tester.tap(find.widgetWithText(CustomButton, AppStrings.openSettings));
    await tester.pumpAndSettle();
    expect(settingsCalled, isTrue);

    // Tap Upload a file instead
    await tester.tap(find.text(AppStrings.uploadFileInstead));
    await tester.pumpAndSettle();
    expect(uploadCalled, isTrue);
  });

  testWidgets(
      'Returning from Settings with permission granted triggers onPermissionGranted',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool grantedCalled = false;
    PermissionStatus currentStatus = PermissionStatus.denied;

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => currentStatus,
        onPermissionGranted: () => grantedCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);

    // Simulate user returning from Settings having enabled camera permission
    currentStatus = PermissionStatus.granted;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(grantedCalled, isTrue);
  });

  testWidgets(
      'Returning from Settings with permission still denied stays on CameraAccessDeniedView',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool grantedCalled = false;
    PermissionStatus currentStatus = PermissionStatus.denied;

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => currentStatus,
        onPermissionGranted: () => grantedCalled = true,
      ),
    );
    await tester.pumpAndSettle();

    // Simulate user returning from Settings without granting permission
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(grantedCalled, isFalse);
    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);
  });
}
