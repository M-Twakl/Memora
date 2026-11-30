import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/chat_conversation_model.dart';
import '../widgets/chat_detail_app_bar.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/chat_message_bubble.dart';

/// 1-on-1 Chat Conversation Detail screen matching Figma Frame 1:2618.
class ChatDetailView extends StatefulWidget {
  const ChatDetailView({
    super.key,
    this.conversation,
  });

  final ChatConversation? conversation;

  @override
  State<ChatDetailView> createState() => _ChatDetailViewState();
}

class _ChatDetailViewState extends State<ChatDetailView> {
  late ChatConversation _conversation;
  late List<ChatMessage> _messages;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _conversation = widget.conversation ?? ChatConversation.mockConversations.first;
    _messages = List.of(_conversation.messages);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    final now = TimeOfDay.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');

    final newMessage = ChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      text: text,
      isDoctor: false,
      timestamp: '$hour:$minute',
    );

    setState(() {
      // Insert before typing indicator if present
      final typingIndex = _messages.indexWhere((m) => m.isTypingIndicator);
      if (typingIndex != -1) {
        _messages.insert(typingIndex, newMessage);
      } else {
        _messages.add(newMessage);
      }
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: ChatDetailAppBar(conversation: _conversation),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // 1. Messages Stream
            Expanded(
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                itemCount: _messages.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return ChatMessageBubble(message: _messages[index]);
                },
              ),
            ),

            // 2. Chat Input Bar
            ChatInputBar(
              onSendMessage: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
