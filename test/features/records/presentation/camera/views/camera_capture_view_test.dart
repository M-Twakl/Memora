import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/records/presentation/camera/views/camera_capture_view.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  Widget buildTestWidget({
    VoidCallback? onBackPressed,
    ValueChanged<String>? onPhotoCaptured,
    VoidCallback? onPermissionDenied,
    Future<PermissionStatus> Function()? checkPermissionStatus,
  }) {
    return MaterialApp(
      home: CameraCaptureView(
        onBackPressed: onBackPressed,
        onPhotoCaptured: onPhotoCaptured,
        onPermissionDenied: onPermissionDenied,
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
      'CameraCaptureView renders viewfinder brackets, back button, and shutter button matching Frame 91:2834 when permission granted',
      (tester) async {
    setStandardPhoneViewport(tester);

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => PermissionStatus.granted,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Back button
    expect(find.byType(SvgPicture), findsOneWidget);

    // 2. Viewfinder area and camera guidance
    expect(find.text(AppStrings.takePhoto), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt_outlined), findsOneWidget);

    // 3. Shutter button at the bottom
    expect(find.byIcon(Icons.camera_alt), findsOneWidget);
  });

  testWidgets(
      'CameraCaptureView triggers capture and back callbacks',
      (tester) async {
    setStandardPhoneViewport(tester);
    bool backInvoked = false;
    String? capturedPath;

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => PermissionStatus.granted,
        onBackPressed: () => backInvoked = true,
        onPhotoCaptured: (path) => capturedPath = path,
      ),
    );
    await tester.pumpAndSettle();

    // Tap back button
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(backInvoked, isTrue);

    // Tap shutter button
    await tester.tap(find.byIcon(Icons.camera_alt));
    await tester.pumpAndSettle();
    expect(capturedPath, isNotNull);
  });

  testWidgets(
      'CameraCaptureView automatically switches from denied view to camera viewfinder when permission is granted upon resuming from Settings',
      (tester) async {
    setStandardPhoneViewport(tester);
    PermissionStatus currentStatus = PermissionStatus.denied;

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => currentStatus,
      ),
    );
    await tester.pumpAndSettle();

    // Initially displays CameraAccessDeniedView
    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt), findsNothing);

    // User returns from Settings with permission granted
    currentStatus = PermissionStatus.granted;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    // Automatically transitions to camera view!
    expect(find.text(AppStrings.cameraAccessOffTitle), findsNothing);
    expect(find.byIcon(Icons.camera_alt), findsOneWidget);
    expect(find.text(AppStrings.takePhoto), findsOneWidget);
  });

  testWidgets(
      'CameraCaptureView remains on denied view if returning without granting permission',
      (tester) async {
    setStandardPhoneViewport(tester);
    PermissionStatus currentStatus = PermissionStatus.denied;

    await tester.pumpWidget(
      buildTestWidget(
        checkPermissionStatus: () async => currentStatus,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);

    // User returns from Settings still denied
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    // Stays on denied view
    expect(find.text(AppStrings.cameraAccessOffTitle), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt), findsNothing);
  });
}
