import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import 'package:memora/features/chat/presentation/widgets/chat_conversation_tile.dart';

void main() {
  group('ChatConversationTile', () {
    testWidgets('renders doctor name, last message, time, and badge',
        (tester) async {
      bool tapped = false;
      const conversation = ChatConversation(
        id: 'c1',
        doctorId: 'd1',
        doctorName: 'Dr. Asmaa Ali',
        doctorImage: AppAssets.doctorAsmaaAli,
        lastMessage: 'Typing...',
        lastMessageTime: '18:23',
        unreadCount: 1,
        isPinned: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatConversationTile(
              conversation: conversation,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Dr. Asmaa Ali'), findsOneWidget);
      expect(find.text('Typing...'), findsOneWidget);
      expect(find.text('18:23'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byType(ChatConversationTile));
      await tester.pump();
      expect(tapped, isTrue);
    });
  });
}
