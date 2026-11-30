import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/chat_conversation_model.dart';
import '../widgets/chat_conversation_tile.dart';

/// Chats Inbox screen matching Figma Frame 1:2673.
/// Used as Tab 2 in [MainScreen].
class ChatsListView extends StatelessWidget {
  const ChatsListView({
    super.key,
    this.conversations,
    this.showBackButton = true,
    this.onBackPressed,
  });

  final List<ChatConversation>? conversations;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    final chatList = conversations ?? ChatConversation.mockConversations;
    final topPadding = MediaQuery.paddingOf(context).top;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          // 1. Top Header Bar (Matching Record title bar in Figma Frame 1:2779)
          Container(
            height: 48,
            margin: EdgeInsets.only(
              top: topPadding > 0 ? topPadding + 8 : 16,
              bottom: 12,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Center(
                  child: Text(
                    AppStrings.chats,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textOnboardingDark,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                if (showBackButton && (canPop || onBackPressed != null))
                  Positioned(
                    left: 16,
                    child: GestureDetector(
                      onTap: () {
                        if (onBackPressed != null) {
                          onBackPressed!();
                        } else if (canPop) {
                          context.pop();
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textOnboardingDark,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 2. Conversation List
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(
                top: 4,
                bottom: bottomPadding + 96, // Leave space for floating navigation bar
              ),
              itemCount: chatList.length,
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFF1F5F9),
                indent: 78,
                endIndent: 16,
              ),
              itemBuilder: (context, index) {
                final conversation = chatList[index];
                return ChatConversationTile(
                  conversation: conversation,
                  onTap: () {
                    context.push(AppRoutes.chatDetail, extra: conversation);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
