import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/profile/presentation/views/patient_qr_view.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: child,
    );
  }

  group('PatientQrView Widget Tests', () {
    testWidgets('renders top bar, doctor preview card, QR code, avatar, and notice banner',
        (tester) async {
      await tester.pumpWidget(buildTestableWidget(const PatientQrView()));
      await tester.pumpAndSettle();

      // App bar
      expect(find.text(AppStrings.patientQr), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

      // Doctor preview card
      expect(find.text(AppStrings.previewAsDoctor), findsOneWidget);
      expect(find.text(AppStrings.previewAsDoctorSubtitle), findsOneWidget);

      // Large QR code + eye icon + info icon
      expect(find.byType(SvgPicture), findsNWidgets(3));

      // User name
      expect(find.text(AppStrings.defaultProfileUserName), findsOneWidget);

      // Notice message
      expect(find.text(AppStrings.patientQrNotice), findsOneWidget);
    });

    testWidgets('triggers onBackTap when back button pressed', (tester) async {
      bool backTapped = false;
      await tester.pumpWidget(buildTestableWidget(PatientQrView(
        onBackTap: () {
          backTapped = true;
        },
      )));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await tester.pumpAndSettle();

      expect(backTapped, isTrue);
    });

    testWidgets('triggers onDoctorPreviewTap when doctor card pressed',
        (tester) async {
      bool previewTapped = false;
      await tester.pumpWidget(buildTestableWidget(PatientQrView(
        onDoctorPreviewTap: () {
          previewTapped = true;
        },
      )));
      await tester.pumpAndSettle();

      await tester.tap(find.text(AppStrings.previewAsDoctor));
      await tester.pumpAndSettle();

      expect(previewTapped, isTrue);
    });
  });
}
