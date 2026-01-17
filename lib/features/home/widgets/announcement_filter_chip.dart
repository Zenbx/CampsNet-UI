import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/post.dart';

/// Filter chip for announcement types
class AnnouncementFilterChip extends StatelessWidget {
  final AnnouncementType type;
  final bool isSelected;
  final VoidCallback onTap;

  const AnnouncementFilterChip({
    super.key,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.normal,
        curve: AppCurves.standard,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [AppColors.amberSignature, AppColors.amberDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected
              ? null
              : (isDark ? AppColors.surfaceDark : AppColors.surfaceLight),
          borderRadius: AppRadius.radiusFull,
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : (isDark
                    ? AppColors.amberSignature.withValues(alpha: 0.3)
                    : AppColors.amberDark.withValues(alpha: 0.2)),
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.amberSignature.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getTypeIcon(type),
              size: 16,
              color: isSelected
                  ? AppColors.primaryDark
                  : (isDark ? AppColors.amberSignature : AppColors.amberDark),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              type.displayName,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? AppColors.primaryDark
                        : (isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTypeIcon(AnnouncementType type) {
    switch (type) {
      case AnnouncementType.administration:
        return LucideIcons.building;
      case AnnouncementType.club:
        return LucideIcons.users;
      case AnnouncementType.association:
        return LucideIcons.briefcase;
      case AnnouncementType.none:
        return LucideIcons.layoutGrid;
    }
  }
}
