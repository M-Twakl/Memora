import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/auth/presentation/identity/views/authenticate_id_view.dart';
import 'package:memora/features/auth/presentation/identity/views/verify_identity_step_view.dart';

void main() {
  group('AuthenticateIdView (Figma Frame 1:1899 & 1:1973)', () {
    Widget buildAuthenticateIdTestWidget({
      VoidCallback? onBackPressed,
      ValueChanged<({XFile? front, XFile? back})>? onNext,
      Future<XFile?> Function(ImageSource source)? imagePickerHandler,
      XFile? initialFront,
      XFile? initialBack,
    }) {
      return MaterialApp(
        home: AuthenticateIdView(
          onBackPressed: onBackPressed,
          onNext: onNext,
          imagePickerHandler: imagePickerHandler,
          initialFront: initialFront,
          initialBack: initialBack,
        ),
      );
    }

    testWidgets('renders all initial elements matching Frame 1:1899',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildAuthenticateIdTestWidget());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.uploadYourIdTitle), findsOneWidget);
      expect(find.text(AppStrings.uploadYourIdSubtitle), findsOneWidget);
      expect(find.text(AppStrings.frontOfId), findsOneWidget);
      expect(find.text(AppStrings.backOfId), findsOneWidget);
      expect(find.text(AppStrings.tapToUploadPhoto), findsNWidgets(2));

      expect(find.text(AppStrings.tipFlatSurface), findsOneWidget);
      expect(find.text(AppStrings.tipReadableText), findsOneWidget);
      expect(find.text(AppStrings.tipAvoidGlare), findsOneWidget);

      // Next button is disabled initially
      final nextButton = tester.widget<ElevatedButton>(
          find.widgetWithText(ElevatedButton, AppStrings.next));
      expect(nextButton.onPressed, isNotNull); // It checks and shows validation on tap
    });

    testWidgets('shows missing back error if only front is added (Frame 1:1973)',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildAuthenticateIdTestWidget(
        initialFront: XFile('/dummy/front.jpg'),
      ));
      await tester.pumpAndSettle();

      expect(find.text('${AppStrings.frontOfId} added'), findsOneWidget);
      expect(find.text(AppStrings.bothSidesRequired), findsNothing);

      // Tap Next without back photo
      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.next));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.bothSidesRequired), findsOneWidget);
    });

    testWidgets('calls onNext when both sides are provided',
        (WidgetTester tester) async {
      ({XFile? front, XFile? back})? result;

      await tester.pumpWidget(buildAuthenticateIdTestWidget(
        initialFront: XFile('/dummy/front.jpg'),
        initialBack: XFile('/dummy/back.jpg'),
        onNext: (res) => result = res,
      ));
      await tester.pumpAndSettle();

      expect(find.text('${AppStrings.frontOfId} added'), findsOneWidget);
      expect(find.text('${AppStrings.backOfId} added'), findsOneWidget);

      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.next));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.front?.path, '/dummy/front.jpg');
      expect(result!.back?.path, '/dummy/back.jpg');
    });

    testWidgets('tapping upload box triggers image picker handler',
        (WidgetTester tester) async {
      ImageSource? pickedSource;
      await tester.pumpWidget(buildAuthenticateIdTestWidget(
        imagePickerHandler: (source) async {
          pickedSource = source;
          return XFile('/dummy/picked.jpg');
        },
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text(AppStrings.tapToUploadPhoto).first);
      await tester.pumpAndSettle();

      expect(pickedSource, ImageSource.gallery);
      expect(find.text('${AppStrings.frontOfId} added'), findsOneWidget);
    });

    testWidgets('tapping back of ID upload box opens gallery (ImageSource.gallery)',
        (WidgetTester tester) async {
      ImageSource? pickedSource;
      await tester.pumpWidget(buildAuthenticateIdTestWidget(
        imagePickerHandler: (source) async {
          pickedSource = source;
          return XFile('/dummy/back_picked.jpg');
        },
      ));
      await tester.pumpAndSettle();

      // Tap the second upload box (Back of ID)
      await tester.tap(find.text(AppStrings.tapToUploadPhoto).last);
      await tester.pumpAndSettle();

      expect(pickedSource, ImageSource.gallery);
      expect(find.text('${AppStrings.backOfId} added'), findsOneWidget);
    });

    testWidgets('tapping back button calls onBackPressed',
        (WidgetTester tester) async {
      bool backCalled = false;
      await tester.pumpWidget(buildAuthenticateIdTestWidget(
        onBackPressed: () => backCalled = true,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(InkWell).first);
      await tester.pumpAndSettle();

      expect(backCalled, isTrue);
    });
  });

  group('VerifyIdentityStepView (Figma Frame 1:1944)', () {
    testWidgets('renders shield emblem, titles, and handles callbacks',
        (WidgetTester tester) async {
      bool nextCalled = false;
      bool backCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: VerifyIdentityStepView(
            onNext: () => nextCalled = true,
            onBackPressed: () => backCalled = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.verifyYourIdentityTitle), findsOneWidget);
      expect(find.text(AppStrings.verifyYourIdentitySubtitle), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, AppStrings.next), findsOneWidget);

      await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.next));
      await tester.pumpAndSettle();
      expect(nextCalled, isTrue);

      await tester.tap(find.byType(InkWell).first);
      await tester.pumpAndSettle();
      expect(backCalled, isTrue);
    });
  });
}
