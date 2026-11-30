import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/chat/presentation/widgets/chat_input_bar.dart';

void main() {
  group('ChatInputBar', () {
    testWidgets('typing and sending triggers onSendMessage callback',
        (tester) async {
      String sentMessage = '';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatInputBar(
              onSendMessage: (msg) => sentMessage = msg,
            ),
          ),
        ),
      );

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text(AppStrings.typeAMessage), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Test message');
      await tester.pump();

      // Tap send button
      await tester.tap(find.byKey(const Key('chat_send_button')));
      await tester.pump();

      expect(sentMessage, 'Test message');
      expect(find.text('Test message'), findsNothing); // verified input cleared
    });
  });
}
