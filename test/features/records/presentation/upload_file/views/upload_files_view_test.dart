// ignore_for_file: depend_on_referenced_packages
import 'dart:typed_data';
import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/records/domain/models/uploaded_file_item.dart';
import 'package:memora/features/records/presentation/upload_file/views/upload_files_view.dart';

base class MockPlatformFile extends PlatformFile {
  MockPlatformFile({
    required this.name,
    required String path,
    this.sizeBytes = 100,
  }) : uri = Uri.file(path);

  @override
  final String name;

  @override
  final Uri uri;

  final int sizeBytes;

  @override
  XFile get xFile => XFile(path ?? '');

  @override
  int? lengthSync() => sizeBytes;

  @override
  Future<int?> length() async => sizeBytes;

  @override
  Future<Uint8List> readAsBytes() async => Uint8List(0);

  @override
  Stream<Uint8List> readAsByteStream() => const Stream.empty();
}

void main() {
  Widget buildTestableWidget({
    VoidCallback? onBackPressed,
    ValueChanged<List<UploadedFileItem>>? onConfirmAndSave,
    List<UploadedFileItem>? initialFiles,
    Future<List<PlatformFile>?> Function()? filePickerHandler,
  }) {
    return MaterialApp(
      home: UploadFilesView(
        onBackPressed: onBackPressed,
        onConfirmAndSave: onConfirmAndSave,
        initialFiles: initialFiles,
        filePickerHandler: filePickerHandler,
      ),
    );
  }

  group('UploadFilesView - Empty State (Figma Frame 91:3103)', () {
    testWidgets('renders all empty state elements with disabled Confirm button',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Header
      expect(find.text(AppStrings.uploadFileTitle), findsOneWidget);
      expect(find.text(AppStrings.uploadFileSubtitle), findsOneWidget);

      // Upload Box Prompt
      expect(find.text(AppStrings.tapToChooseFiles), findsOneWidget);
      expect(find.text(AppStrings.fromPhoneOrCloud), findsOneWidget);

      // Empty Selection Section
      expect(find.text(AppStrings.selected), findsOneWidget);
      expect(find.text(AppStrings.noFilesSelectedYet), findsOneWidget);
      expect(find.text(AppStrings.chooseFileToGetStarted), findsOneWidget);
      expect(find.text(AppStrings.reviewFilesBeforeSaving), findsOneWidget);

      // Confirm & Save button is disabled
      final confirmButtonFinder = find.widgetWithText(ElevatedButton, AppStrings.confirmAndSave);
      expect(confirmButtonFinder, findsOneWidget);
      final elevatedButton = tester.widget<ElevatedButton>(confirmButtonFinder);
      expect(elevatedButton.onPressed, isNull);
    });

    testWidgets('triggers onBackPressed when back button is tapped',
        (WidgetTester tester) async {
      bool backTapped = false;
      await tester.pumpWidget(buildTestableWidget(
        onBackPressed: () => backTapped = true,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(InkWell).first);
      await tester.pumpAndSettle();

      expect(backTapped, isTrue);
    });
  });

  group('UploadFilesView - Selected & Success State (Figma Frame 91:2849)', () {
    testWidgets('renders success and uploading cards properly',
        (WidgetTester tester) async {
      final initial = [
        const UploadedFileItem(
          id: '1',
          name: 'blood-test.pdf',
          status: UploadFileStatus.completed,
        ),
        const UploadedFileItem(
          id: '2',
          name: 'xray-report.jpg',
          status: UploadFileStatus.uploading,
          progress: 0.4,
        ),
      ];

      await tester.pumpWidget(buildTestableWidget(initialFiles: initial));
      await tester.pumpAndSettle();

      expect(find.text('blood-test.pdf'), findsOneWidget);
      expect(find.text('xray-report.jpg'), findsOneWidget);

      // Confirm & Save button is enabled because there's at least one completed and 0 rejected
      final confirmButtonFinder = find.widgetWithText(ElevatedButton, AppStrings.confirmAndSave);
      final elevatedButton = tester.widget<ElevatedButton>(confirmButtonFinder);
      expect(elevatedButton.onPressed, isNotNull);
    });

    testWidgets('triggers onConfirmAndSave when button is enabled and tapped',
        (WidgetTester tester) async {
      List<UploadedFileItem>? confirmed;
      final initial = [
        const UploadedFileItem(
          id: '1',
          name: 'blood-test.pdf',
          status: UploadFileStatus.completed,
        ),
      ];

      await tester.pumpWidget(buildTestableWidget(
        initialFiles: initial,
        onConfirmAndSave: (files) => confirmed = files,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.confirmAndSave));
      await tester.pumpAndSettle();

      expect(confirmed, isNotNull);
      expect(confirmed!.length, 1);
      expect(confirmed!.first.name, 'blood-test.pdf');
    });
  });

  group('UploadFilesView - Rejected Files State (Figma Frame 91:3051)', () {
    testWidgets('renders rejected files with error messages and recovery options',
        (WidgetTester tester) async {
      final initial = [
        const UploadedFileItem(
          id: '1',
          name: 'clinic-notes.docx',
          status: UploadFileStatus.rejected,
          errorMessage: AppStrings.unsupportedFileTypeMessage,
          recoveryActionLabel: AppStrings.replaceFile,
        ),
        const UploadedFileItem(
          id: '2',
          name: 'corrupt-scan.pdf',
          status: UploadFileStatus.rejected,
          errorMessage: AppStrings.corruptPdfMessage,
          recoveryActionLabel: AppStrings.retryReplace,
        ),
      ];

      await tester.pumpWidget(buildTestableWidget(initialFiles: initial));
      await tester.pumpAndSettle();

      expect(find.textContaining('selected · 2 files need attention'), findsOneWidget);
      expect(find.text('clinic-notes.docx'), findsOneWidget);
      expect(find.text(AppStrings.unsupportedFileTypeMessage), findsOneWidget);
      expect(find.text(AppStrings.replaceFile), findsOneWidget);

      expect(find.text('corrupt-scan.pdf'), findsOneWidget);
      expect(find.text(AppStrings.corruptPdfMessage), findsOneWidget);
      expect(find.text(AppStrings.retryReplace), findsOneWidget);

      expect(find.text(AppStrings.noValidFilesReady), findsOneWidget);

      // Confirm button is disabled because all are rejected
      final confirmButtonFinder = find.widgetWithText(ElevatedButton, AppStrings.confirmAndSave);
      final elevatedButton = tester.widget<ElevatedButton>(confirmButtonFinder);
      expect(elevatedButton.onPressed, isNull);
    });

    testWidgets('removing rejected file removes it from list',
        (WidgetTester tester) async {
      final initial = [
        const UploadedFileItem(
          id: '1',
          name: 'clinic-notes.docx',
          status: UploadFileStatus.rejected,
          errorMessage: AppStrings.unsupportedFileTypeMessage,
          recoveryActionLabel: AppStrings.replaceFile,
        ),
      ];

      await tester.pumpWidget(buildTestableWidget(initialFiles: initial));
      await tester.pumpAndSettle();

      expect(find.text('clinic-notes.docx'), findsOneWidget);

      // Tap Remove
      await tester.tap(find.text(AppStrings.remove));
      await tester.pumpAndSettle();

      expect(find.text('clinic-notes.docx'), findsNothing);
      expect(find.text(AppStrings.noFilesSelectedYet), findsOneWidget);
    });

    testWidgets('picking valid file via upload area adds it to list',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(
        filePickerHandler: () async {
          return [
            MockPlatformFile(
              name: 'my-lab-test.pdf',
              path: '/dummy/my-lab-test.pdf',
              sizeBytes: 2048,
            ),
          ];
        },
      ));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.noFilesSelectedYet), findsOneWidget);

      // Tap dashed upload area
      await tester.tap(find.text(AppStrings.tapToChooseFiles));
      await tester.pumpAndSettle();

      expect(find.text('my-lab-test.pdf'), findsOneWidget);
      expect(find.text(AppStrings.noFilesSelectedYet), findsNothing);
    });

    testWidgets('replacing rejected file updates item to valid completed state',
        (WidgetTester tester) async {
      final initial = [
        const UploadedFileItem(
          id: '1',
          name: 'clinic-notes.docx',
          status: UploadFileStatus.rejected,
          errorMessage: AppStrings.unsupportedFileTypeMessage,
          recoveryActionLabel: AppStrings.replaceFile,
        ),
      ];

      await tester.pumpWidget(buildTestableWidget(
        initialFiles: initial,
        filePickerHandler: () async {
          return [
            MockPlatformFile(
              name: 'valid-notes.pdf',
              path: '/dummy/valid-notes.pdf',
              sizeBytes: 4096,
            ),
          ];
        },
      ));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.replaceFile), findsOneWidget);

      await tester.tap(find.text(AppStrings.replaceFile));
      await tester.pumpAndSettle();

      expect(find.text('valid-notes.pdf'), findsOneWidget);
      expect(find.text('clinic-notes.docx'), findsNothing);

      // Confirm button is now enabled
      final confirmButtonFinder = find.widgetWithText(ElevatedButton, AppStrings.confirmAndSave);
      final elevatedButton = tester.widget<ElevatedButton>(confirmButtonFinder);
      expect(elevatedButton.onPressed, isNotNull);
    });
  });
}
