import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

/// Stats row with icons and numbers (members, posts, etc.)
class CommunityStatsRow extends StatelessWidget {
  final int memberCount;
  final int? postCount;
  final bool? isPrivate;
  final bool compact;

  const CommunityStatsRow({
    super.key,
    required this.memberCount,
    this.postCount,
    this.isPrivate,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StatItem(
          icon: LucideIcons.users,
          value: _formatCount(memberCount),
          isDark: isDark,
          compact: compact,
        ),
        if (postCount != null) ...[
          const SizedBox(width: AppSpacing.md),
          _StatItem(
            icon: LucideIcons.messageSquare,
            value: _formatCount(postCount!),
            isDark: isDark,
            compact: compact,
          ),
        ],
        if (isPrivate != null && isPrivate!) ...[
          const SizedBox(width: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: AppColors.amberSignature.withValues(alpha: 0.2),
              borderRadius: AppRadius.radiusSM,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  LucideIcons.lock,
                  size: 10,
                  color: AppColors.amberSignature,
                ),
                const SizedBox(width: 4),
                Text(
                  'Privé',
                  style: AppTypography.badge(AppColors.amberSignature),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final bool isDark;
  final bool compact;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.isDark,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: compact ? 14 : 16,
          color: AppColors.amberSignature,
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: AppTypography.badge(
            isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ).copyWith(
            fontSize: compact ? 11 : 12,
          ),
        ),
      ],
    );
  }
}
