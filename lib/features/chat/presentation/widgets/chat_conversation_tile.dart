import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/chat_conversation_model.dart';

/// Renders a single conversation row in the Chats Inbox.
/// Matches Figma Frame 1:2673.
class ChatConversationTile extends StatelessWidget {
  const ChatConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final ChatConversation conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool hasUnread = conversation.unreadCount > 0;

    return InkWell(
      onTap: onTap,
      splashColor: AppColors.primarySoft,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // 1. Doctor Avatar
            _buildAvatar(),
            const SizedBox(width: 14),

            // 2. Doctor Name & Last Message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    conversation.doctorName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textOnboardingDark,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    conversation.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: conversation.isTyping
                          ? const Color(0xFFB0B2B2)
                          : const Color(0xFFB0B2B2),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // 3. Time, Pinned Icon & Unread Badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  conversation.lastMessageTime,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: hasUnread
                        ? AppColors.primary
                        : const Color(0xFFB0B2B2),
                  ),
                ),
                const SizedBox(height: 6),
                _buildTrailingIndicator(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.divider,
        image: DecorationImage(
          image: AssetImage(conversation.doctorImage),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTrailingIndicator() {
    if (conversation.unreadCount > 0) {
      return Container(
        width: 18,
        height: 18,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Text(
          '${conversation.unreadCount}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            height: 1.0,
          ),
        ),
      );
    }

    if (conversation.isPinned) {
      return SvgPicture.asset(
        AppAssets.icChatPin,
        width: 16,
        height: 16,
        colorFilter: const ColorFilter.mode(
          Color(0xFFB0B2B2),
          BlendMode.srcIn,
        ),
      );
    }

    return const SizedBox(width: 18, height: 18);
  }
}
