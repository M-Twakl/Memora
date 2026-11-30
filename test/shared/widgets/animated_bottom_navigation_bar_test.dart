import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/shared/widgets/animated_bottom_navigation_bar.dart';
import 'package:memora/main_screen.dart';

void main() {
  group('AnimatedBottomNavigationBar & MainScreen Tests', () {
    testWidgets('AnimatedBottomNavigationBar renders all 5 tabs and handles tap',
        (tester) async {
      int tappedIndex = -1;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: AnimatedBottomNavigationBar(
              currentIndex: 0,
              onTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Active tab displays label
      expect(find.text(AppStrings.navHome), findsOneWidget);

      // Tap tab 1 ("Find a doctor")
      final doctorTabFinder = find.byType(InkWell).at(1);
      await tester.tap(doctorTabFinder);
      await tester.pumpAndSettle();

      expect(tappedIndex, 1);
    });

    testWidgets('MainScreen switches between child tabs on tap',
        (tester) async {
      int reportedIndex = -1;

      await tester.pumpWidget(
        MaterialApp(
          home: MainScreen(
            initialIndex: 0,
            onTabChanged: (index) => reportedIndex = index,
            children: const [
              Text('Screen 0: Home'),
              Text('Screen 1: Find Doctor'),
              Text('Screen 2: Chat'),
              Text('Screen 3: Donation'),
              Text('Screen 4: Profile'),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Screen 0 visible initially
      expect(find.text('Screen 0: Home'), findsOneWidget);

      // Tap tab 1
      await tester.tap(find.byType(InkWell).at(1));
      await tester.pumpAndSettle();

      expect(reportedIndex, 1);
      expect(find.text('Screen 1: Find Doctor'), findsOneWidget);
    });
  });
}
