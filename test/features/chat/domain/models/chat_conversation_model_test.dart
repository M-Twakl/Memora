import 'package:flutter_test/flutter_test.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';

void main() {
  group('ChatConversationModel', () {
    test('mockConversations contains 5 items matching Figma', () {
      expect(ChatConversation.mockConversations.length, 5);
      final first = ChatConversation.mockConversations.first;
      expect(first.doctorName, 'Dr. Asmaa Ali');
      expect(first.isPinned, isTrue);
      expect(first.unreadCount, 1);
      expect(first.isTyping, isTrue);
      expect(first.messages.isNotEmpty, isTrue);
    });

    test('copyWith updates properties correctly', () {
      const conv = ChatConversation(
        id: '1',
        doctorId: 'd1',
        doctorName: 'Dr. Test',
        doctorImage: 'img',
        lastMessage: 'Hi',
        lastMessageTime: '12:00',
      );

      final updated = conv.copyWith(
        lastMessage: 'Hello there',
        unreadCount: 3,
        isPinned: true,
      );

      expect(updated.lastMessage, 'Hello there');
      expect(updated.unreadCount, 3);
      expect(updated.isPinned, isTrue);
      expect(updated.doctorName, 'Dr. Test');
    });

    test('ChatMessage copyWith works as expected', () {
      const msg = ChatMessage(
        id: 'm1',
        text: 'Initial',
        isDoctor: false,
      );

      final updated = msg.copyWith(
        text: 'Updated text',
        isDoctor: true,
      );

      expect(updated.text, 'Updated text');
      expect(updated.isDoctor, isTrue);
      expect(updated.id, 'm1');
    });
  });
}
