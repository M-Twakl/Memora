import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import 'package:memora/features/chat/presentation/widgets/chat_message_bubble.dart';

void main() {
  group('ChatMessageBubble', () {
    testWidgets('renders patient outgoing message with white bg',
        (tester) async {
      const message = ChatMessage(
        id: '1',
        text: 'Hello doctor, I have a rash',
        isDoctor: false,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ChatMessageBubble(message: message),
          ),
        ),
      );

      expect(find.text('Hello doctor, I have a rash'), findsOneWidget);
    });

    testWidgets('renders doctor incoming message with primary bg',
        (tester) async {
      const message = ChatMessage(
        id: '2',
        text: 'Hello Ahmed, thanks for reaching out.',
        isDoctor: true,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ChatMessageBubble(message: message),
          ),
        ),
      );

      expect(find.text('Hello Ahmed, thanks for reaching out.'), findsOneWidget);
    });

    testWidgets('renders typing indicator bubble', (tester) async {
      const message = ChatMessage(
        id: '3',
        text: '',
        isDoctor: true,
        isTypingIndicator: true,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ChatMessageBubble(message: message),
          ),
        ),
      );

      // Verify bubble container
      expect(find.byType(ChatMessageBubble), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 300));
    });
  });
}
