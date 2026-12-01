import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/medical_record/domain/models/patient_medical_record_model.dart';
import 'package:memora/features/medical_record/presentation/views/patient_medical_record_view.dart';
import 'package:memora/features/medical_record/presentation/widgets/doctor_notes_card.dart';
import 'package:memora/features/medical_record/presentation/widgets/imaging_studies_card.dart';
import 'package:memora/features/medical_record/presentation/widgets/lab_results_card.dart';
import 'package:memora/features/medical_record/presentation/widgets/patient_identity_header_card.dart';
import 'package:memora/features/medical_record/presentation/widgets/vitals_grid_card.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: child,
    );
  }

  group('PatientMedicalRecordView - Patient View (Figma Frame 1:2797)', () {
    testWidgets('renders title bar, patient identity, severe allergy, quick actions, and all 13 sections',
        (tester) async {
      tester.view.physicalSize = const Size(430, 6200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        buildTestableWidget(const PatientMedicalRecordView()),
      );
      await tester.pumpAndSettle();

      // App bar & title
      expect(find.text(AppStrings.patientMedicalRecord), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

      // Identity Header + Severe Allergy Alert
      expect(find.byType(PatientIdentityHeaderCard), findsOneWidget);
      expect(find.text('Noah Hassan'), findsOneWidget);
      expect(find.text('28 years · Male · DOB 14 May 1985'), findsOneWidget);
      expect(find.text('MRN MR-204816 · Blood O+'), findsOneWidget);
      expect(find.text('Penicillin — severe allergy'), findsOneWidget);

      // Quick actions visible in patient view
      expect(find.text(AppStrings.callAction), findsOneWidget);
      expect(find.text(AppStrings.messageAction), findsOneWidget);
      expect(find.text(AppStrings.newVisitAction), findsOneWidget);

      // All 13 section headers
      expect(find.byType(VitalsGridCard), findsOneWidget);
      expect(find.text(AppStrings.latestVitals), findsOneWidget);
      expect(find.text(AppStrings.allergiesTitle), findsOneWidget);
      expect(find.text(AppStrings.conditionsAndDiagnoses), findsOneWidget);
      expect(find.text(AppStrings.currentMedications), findsOneWidget);
      expect(find.byType(LabResultsCard), findsOneWidget);
      expect(find.text(AppStrings.labResultsTitle), findsOneWidget);
      expect(find.byType(ImagingStudiesCard), findsOneWidget);
      expect(find.text(AppStrings.imagingAndStudies), findsOneWidget);
      expect(find.text(AppStrings.surgicalHistory), findsOneWidget);
      expect(find.text(AppStrings.familyAndHereditaryHistory), findsOneWidget);
      expect(find.text(AppStrings.visitsAndHospitalizations), findsOneWidget);
      expect(find.text(AppStrings.immunizationsTitle), findsOneWidget);
      expect(find.text(AppStrings.lifestyleTitle), findsOneWidget);
      expect(find.text(AppStrings.contactsAndInsurance), findsOneWidget);
      expect(find.byType(DoctorNotesCard), findsOneWidget);
      expect(find.text(AppStrings.doctorNotesTitle), findsOneWidget);

      // Add actions present in patient view (6 sections: allergies, surgeries, family, immunizations, lifestyle, contacts)
      expect(find.text(AppStrings.addAction), findsNWidgets(6));
      // See all actions (7 sections)
      expect(find.text(AppStrings.seeAll), findsNWidgets(7));
      // Imaging 'View report' buttons
      expect(find.text(AppStrings.viewReportAction), findsNWidgets(6));

      // Verify left alignment of Imaging & Studies entries matching section heading
      final sectionHeadingDx =
          tester.getTopLeft(find.text(AppStrings.imagingAndStudies)).dx;
      final xrayTitleDx = tester.getTopLeft(find.text('X-ray · Chest')).dx;
      final viewReportDx =
          tester.getTopLeft(find.text(AppStrings.viewReportAction).first).dx;
      expect(xrayTitleDx, equals(sectionHeadingDx));
      expect(viewReportDx, equals(sectionHeadingDx));

      // Verify Quick Action button sizes on 393px width are not squished
      final callSize = tester.getSize(
        find.ancestor(
          of: find.text(AppStrings.callAction),
          matching: find.byType(SizedBox),
        ).first,
      );
      final messageSize = tester.getSize(
        find.ancestor(
          of: find.text(AppStrings.messageAction),
          matching: find.byType(SizedBox),
        ).first,
      );
      expect(callSize.width, greaterThan(80));
      expect(messageSize.width, greaterThan(80));
      expect(callSize.height, equals(56));
    });

    testWidgets('triggers quick action, section action, view report, and back callbacks',
        (tester) async {
      tester.view.physicalSize = const Size(430, 6200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      bool backTapped = false;
      bool callTapped = false;
      bool messageTapped = false;
      bool newVisitTapped = false;
      String? actionSection;
      ImagingStudyItem? selectedStudy;

      await tester.pumpWidget(
        buildTestableWidget(
          PatientMedicalRecordView(
            onBackTap: () => backTapped = true,
            onCallTap: () => callTapped = true,
            onMessageTap: () => messageTapped = true,
            onNewVisitTap: () => newVisitTapped = true,
            onSectionActionTap: (title) => actionSection = title,
            onViewReportTap: (study) => selectedStudy = study,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(AppStrings.callAction));
      expect(callTapped, isTrue);

      await tester.tap(find.text(AppStrings.messageAction));
      expect(messageTapped, isTrue);

      await tester.tap(find.text(AppStrings.newVisitAction));
      expect(newVisitTapped, isTrue);

      await tester.tap(find.text(AppStrings.addAction).first);
      expect(actionSection, AppStrings.allergiesTitle);

      await tester.tap(find.text(AppStrings.viewReportAction).first);
      expect(selectedStudy?.title, 'X-ray · Chest');

      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      expect(backTapped, isTrue);
    });

    testWidgets('opens bottom sheet report preview when tapping View report without override callback',
        (tester) async {
      tester.view.physicalSize = const Size(430, 6200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        buildTestableWidget(const PatientMedicalRecordView()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(AppStrings.viewReportAction).first);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('PA and lateral chest radiographs'),
        findsOneWidget,
      );
    });
  });

  group('PatientMedicalRecordView - Doctor View (Figma Frame 1:2835)', () {
    testWidgets('hides quick actions and Add buttons while keeping See all and medical data visible',
        (tester) async {
      tester.view.physicalSize = const Size(430, 6200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        buildTestableWidget(
          const PatientMedicalRecordView(isDoctorView: true),
        ),
      );
      await tester.pumpAndSettle();

      // Patient identity & severe allergy remain visible
      expect(find.text('Noah Hassan'), findsOneWidget);
      expect(find.text('Penicillin — severe allergy'), findsOneWidget);

      // Quick actions hidden in read-only doctor view
      expect(find.text(AppStrings.callAction), findsNothing);
      expect(find.text(AppStrings.messageAction), findsNothing);
      expect(find.text(AppStrings.newVisitAction), findsNothing);

      // Add buttons hidden in read-only doctor view
      expect(find.text(AppStrings.addAction), findsNothing);

      // See all buttons remain visible
      expect(find.text(AppStrings.seeAll), findsNWidgets(7));

      // Clinical content still rendered
      expect(find.text('128 / 78'), findsOneWidget);
      expect(find.text('Essential hypertension'), findsOneWidget);
      expect(find.text('Amlodipine 5 mg'), findsOneWidget);
      expect(find.text('HbA1c'), findsOneWidget);
      expect(find.text('Assessment'), findsOneWidget);
    });
  });
}
