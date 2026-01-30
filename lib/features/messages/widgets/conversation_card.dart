import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/message.dart';
import '../../../data/mocks/mock_data.dart'; // For currentUser mock

class ConversationCard extends StatelessWidget {
  final Conversation conversation;

  const ConversationCard({super.key, required this.conversation});

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    if (now.day == timestamp.day) {
      return '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
    if (difference.inDays < 7) {
      return [
        'Lun',
        'Mar',
        'Mer',
        'Jeu',
        'Ven',
        'Sam',
        'Dim'
      ][timestamp.weekday - 1];
    }
    return '${timestamp.day}/${timestamp.month}/${timestamp.year % 100}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final bool hasUnread = conversation.unreadCount > 0;
    ChatParticipant? otherUser;
    if (!conversation.isGroup) {
      otherUser = conversation.participants.firstWhere(
          (u) => u.id != MockData.currentUser.id,
          orElse: () => conversation.participants.first);
    }

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm / 2,
      ),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Theme.of(context).dividerColor,
            child: conversation.isGroup
                ? Icon(LucideIcons.users,
                    size: 28, color: colorScheme.secondary)
                : Text(
                    otherUser!.initials,
                    style: textTheme.titleLarge
                        ?.copyWith(color: colorScheme.secondary),
                  ),
          ),
          if (!conversation.isGroup && otherUser != null && otherUser.isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: colorScheme.background, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        conversation.name,
        style: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        conversation.lastMessage?.content ?? 'Pas encore de messages',
        style: textTheme.bodyMedium?.copyWith(
          color:
              hasUnread ? colorScheme.onSurface : textTheme.bodyMedium?.color,
          fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (conversation.lastMessage != null)
            Text(
              _formatTimestamp(conversation.lastMessage!.timestamp),
              style: textTheme.bodySmall?.copyWith(
                color: hasUnread
                    ? colorScheme.primary
                    : textTheme.bodySmall?.color,
                fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          const SizedBox(height: AppSpacing.xs),
          hasUnread
              ? CircleAvatar(
                  radius: 11,
                  backgroundColor: colorScheme.primary,
                  child: Text(
                    '${conversation.unreadCount}',
                    style: AppTypography.badge(colorScheme.onPrimary)
                        .copyWith(fontSize: 12),
                  ),
                )
              : (conversation.lastMessage?.status == 'read' &&
                      conversation.lastMessage?.senderId ==
                          MockData.currentUser.id)
                  ? Icon(LucideIcons.checkCircle2,
                      size: 20, color: colorScheme.primary)
                  : const SizedBox(width: 22, height: 22),
        ],
      ),
      onTap: () {
        if (conversation.isGroup) {
          context.push('/chat/group/${conversation.id}');
        } else {
          context.push('/chat/${conversation.id}');
        }
      },
    );
  }
}
