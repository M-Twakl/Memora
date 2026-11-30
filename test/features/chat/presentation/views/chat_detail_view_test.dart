import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import 'package:memora/features/chat/presentation/views/chat_detail_view.dart';
import 'package:memora/features/chat/presentation/widgets/chat_detail_app_bar.dart';
import 'package:memora/features/chat/presentation/widgets/chat_input_bar.dart';
import 'package:memora/features/chat/presentation/widgets/chat_message_bubble.dart';

void main() {
  group('ChatDetailView', () {
    testWidgets('renders doctor info, message bubbles, and input bar',
        (tester) async {
      final conv = ChatConversation.mockConversations.first;

      await tester.pumpWidget(
        MaterialApp(
          home: ChatDetailView(conversation: conv),
        ),
      );

      expect(find.byType(ChatDetailAppBar), findsOneWidget);
      expect(find.text('Dr. Asmaa Ali'), findsOneWidget);
      expect(find.text(AppStrings.online), findsOneWidget);

      expect(find.byType(ChatMessageBubble), findsWidgets);
      expect(find.text('Hello doctor, I’ve had a red itchy rash on my arm for 3 days.'),
          findsOneWidget);
      expect(find.text('Hello Ahmed, thanks for reaching out.'), findsOneWidget);

      expect(find.byType(ChatInputBar), findsOneWidget);
    });

    testWidgets('sending a message appends it to the list', (tester) async {
      tester.view.physicalSize = const Size(393 * 2, 942 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final conv = ChatConversation.mockConversations.first;

      await tester.pumpWidget(
        MaterialApp(
          home: ChatDetailView(conversation: conv),
        ),
      );

      await tester.enterText(find.byType(TextField), 'This is a new test message');
      await tester.pump();

      // Tap send button
      await tester.tap(find.byKey(const Key('chat_send_button')));
      await tester.pump(const Duration(milliseconds: 350));

      expect(
        find.text('This is a new test message', skipOffstage: false),
        findsOneWidget,
      );
    });
  });
}
