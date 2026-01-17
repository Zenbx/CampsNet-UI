import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

/// Facebook-style create announcement card for authorized users
class CreateAnnouncementCard extends StatelessWidget {
  const CreateAnnouncementCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    // TODO: Check if user has authority (admin, club president, association president)
    const hasAuthority = true; // Mock

    if (!hasAuthority) return const SizedBox.shrink();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push('/announcements/create'),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? AppColors.amberSignature.withValues(alpha: 0.1)
                    : AppColors.amberDark.withValues(alpha: 0.1),
              ),
            ),
          ),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.amberSignature.withValues(alpha: 0.6),
                      AppColors.secondaryDark.withValues(alpha: 0.6),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.amberSignature.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  LucideIcons.user,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // Input area
              Expanded(
                child: Text(
                  'Créer une annonce...',
                  style: textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ),

              // Icon indicator
              Icon(
                LucideIcons.edit3,
                size: 18,
                color: isDark
                    ? AppColors.amberSignature
                    : AppColors.amberDark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
