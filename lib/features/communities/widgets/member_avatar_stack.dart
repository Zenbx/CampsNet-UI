import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/user.dart';

/// Stacked avatars showing first N members
class MemberAvatarStack extends StatelessWidget {
  final List<User> members;
  final int maxVisible;
  final double size;

  const MemberAvatarStack({
    super.key,
    required this.members,
    this.maxVisible = 4,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    final visibleMembers = members.take(maxVisible).toList();
    final remainingCount = members.length - maxVisible;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      height: size,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              for (int i = 0; i < visibleMembers.length; i++)
                Positioned(
                  left: i * (size * 0.7),
                  child: _AvatarCircle(
                    user: visibleMembers[i],
                    size: size,
                    isDark: isDark,
                  ),
                ),
              if (remainingCount > 0)
                Positioned(
                  left: visibleMembers.length * (size * 0.7),
                  child: _CountCircle(
                    count: remainingCount,
                    size: size,
                    isDark: isDark,
                  ),
                ),
            ],
          ),
          SizedBox(
            width: (visibleMembers.length + (remainingCount > 0 ? 1 : 0)) *
                (size * 0.7),
          ),
        ],
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final User user;
  final double size;
  final bool isDark;

  const _AvatarCircle({
    required this.user,
    required this.size,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
          width: 2,
        ),
        gradient: user.avatarUrl == null
            ? LinearGradient(
                colors: [
                  AppColors.amberSignature.withValues(alpha: 0.8),
                  AppColors.secondaryDark.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        image: user.avatarUrl != null
            ? DecorationImage(
                image: NetworkImage(user.avatarUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: user.avatarUrl == null
          ? Center(
              child: Text(
                user.initials,
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: size * 0.4,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,
    );
  }
}

class _CountCircle extends StatelessWidget {
  final int count;
  final double size;
  final bool isDark;

  const _CountCircle({
    required this.count,
    required this.size,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.amberSignature,
        border: Border.all(
          color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          '+$count',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: size * 0.35,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
