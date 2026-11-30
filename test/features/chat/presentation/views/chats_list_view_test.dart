import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import 'package:memora/features/chat/presentation/views/chats_list_view.dart';
import 'package:memora/features/chat/presentation/widgets/chat_conversation_tile.dart';

void main() {
  group('ChatsListView', () {
    testWidgets('renders chats title and list of conversations',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ChatsListView(
            showBackButton: false,
          ),
        ),
      );

      expect(find.text(AppStrings.chats), findsOneWidget);
      expect(find.byType(ChatConversationTile),
          findsNWidgets(ChatConversation.mockConversations.length));
      expect(find.text('Dr. Asmaa Ali'), findsOneWidget);
      expect(find.text('Dr. Ahmed Hassan'), findsOneWidget);
      expect(find.text('Dr. Mai Omar'), findsOneWidget);
    });

    testWidgets('calls onBackPressed when back button is pressed',
        (tester) async {
      bool backPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: ChatsListView(
            showBackButton: true,
            onBackPressed: () => backPressed = true,
          ),
        ),
      );

      final backButton = find.byIcon(Icons.arrow_back_ios_new_rounded);
      expect(backButton, findsOneWidget);

      await tester.tap(backButton);
      await tester.pump();
      expect(backPressed, isTrue);
    });
  });
}
