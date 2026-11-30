import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/chat_conversation_model.dart';

/// Top App Bar for the 1-on-1 Chat Detail screen.
/// Matches Figma Frame 1:2654.
class ChatDetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatDetailAppBar({
    super.key,
    required this.conversation,
    this.onBackPressed,
    this.onVideoCallPressed,
    this.onAudioCallPressed,
  });

  final ChatConversation conversation;
  final VoidCallback? onBackPressed;
  final VoidCallback? onVideoCallPressed;
  final VoidCallback? onAudioCallPressed;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Container(
      color: AppColors.scaffoldBackground,
      padding: EdgeInsets.only(
        top: topPadding > 0 ? topPadding : 8,
        left: 12,
        right: 16,
        bottom: 8,
      ),
      child: Row(
        children: [
          // 1. Back Button
          GestureDetector(
            onTap: () {
              if (onBackPressed != null) {
                onBackPressed!();
              } else {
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
          const SizedBox(width: 4),

          // 2. Doctor Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.divider,
              image: DecorationImage(
                image: AssetImage(conversation.doctorImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // 3. Doctor Name & Online Status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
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
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: conversation.isOnline
                            ? AppColors.successGreen
                            : const Color(0xFFB0B2B2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      conversation.isOnline
                          ? AppStrings.online
                          : AppStrings.offline,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFB0B2B2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 4. Video & Audio Call Buttons
          IconButton(
            onPressed: onVideoCallPressed ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Calling ${conversation.doctorName}...'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
            icon: SvgPicture.asset(
              AppAssets.icVideoCall,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
            splashRadius: 20,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(8),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onAudioCallPressed ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Calling ${conversation.doctorName}...'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
            icon: SvgPicture.asset(
              AppAssets.icPhoneCall,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
            splashRadius: 20,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(8),
          ),
        ],
      ),
    );
  }
}
