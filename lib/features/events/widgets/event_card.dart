import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final bool isRegistered;

  const EventCard({
    super.key,
    required this.event,
    this.isRegistered = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final dateFormat = DateFormat('EEE d MMM, HH:mm', 'fr_FR');

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: AppRadius.radiusLG,
        border: Border.all(
          color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
          width: 0.5,
        ),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to event details
        },
        borderRadius: AppRadius.radiusLG,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image (Clean 16:9 ratio)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.surfaceElevatedDark
                      : AppColors.surfaceElevatedLight,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        _getCategoryIcon(event.category),
                        size: 48,
                        color:
                            _getCategoryColor(event.category).withOpacity(0.5),
                      ),
                    ),
                    Positioned(
                      top: AppSpacing.sm,
                      right: AppSpacing.sm,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.black.withOpacity(0.7)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: isDark
                                ? Colors.transparent
                                : Colors.black.withOpacity(0.05),
                          ),
                        ),
                        child: Text(
                          event.category.displayName,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    event.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Metadata Row
                  Row(
                    children: [
                      // Date (Highlighted)
                      Icon(LucideIcons.calendar,
                          size: 14, color: AppColors.amberSignature),
                      const SizedBox(width: 6),
                      Text(
                        dateFormat.format(event.startTime),
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.amberSignature,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      // Location
                      Icon(LucideIcons.mapPin,
                          size: 14, color: textTheme.bodySmall?.color),
                      const SizedBox(width: 6),
                      Container(
                        constraints: const BoxConstraints(maxWidth: 120),
                        child: Text(
                          event.location,
                          style: textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Footer Actions
                  Row(
                    children: [
                      // Participants Avatars (Mock)
                      SizedBox(
                        height: 24,
                        child: Row(
                          children: [
                            ...List.generate(
                                3,
                                (index) => Align(
                                      widthFactor: 0.7,
                                      child: Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.surfaceElevatedDark
                                              : Colors.grey[200],
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: isDark
                                                  ? AppColors.surfaceDark
                                                  : Colors.white,
                                              width: 2),
                                        ),
                                        child: Icon(LucideIcons.user,
                                            size: 12, color: Colors.grey),
                                      ),
                                    )),
                            const SizedBox(width: 8),
                            Text(
                              '${event.participantCount} inscrits',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // Register Button (Small)
                      if (event.status == EventStatus.upcoming)
                        SizedBox(
                          height: 32,
                          child: isRegistered
                              ? OutlinedButton.icon(
                                  onPressed: null,
                                  icon: const Icon(LucideIcons.check, size: 14),
                                  label: const Text('Inscrit'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.success,
                                    side: const BorderSide(
                                        color: AppColors.success),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                  ),
                                )
                              : FilledButton(
                                  onPressed: () {},
                                  style: FilledButton.styleFrom(
                                    backgroundColor:
                                        isDark ? Colors.white : Colors.black,
                                    foregroundColor:
                                        isDark ? Colors.black : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    textStyle: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13),
                                  ),
                                  child: const Text('S\'inscrire'),
                                ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(EventCategory category) {
    switch (category) {
      case EventCategory.academic:
        return AppColors.info;
      case EventCategory.social:
        return AppColors.amberSignature;
      case EventCategory.sports:
        return AppColors.success;
      case EventCategory.culture:
        return const Color(0xFFEC4899);
      case EventCategory.technology:
        return AppColors.secondaryDark;
      case EventCategory.other:
        return AppColors.textSecondaryDark;
    }
  }

  IconData _getCategoryIcon(EventCategory category) {
    switch (category) {
      case EventCategory.academic:
        return LucideIcons.graduationCap;
      case EventCategory.social:
        return LucideIcons.partyPopper;
      case EventCategory.sports:
        return LucideIcons.trophy;
      case EventCategory.culture:
        return LucideIcons.palette;
      case EventCategory.technology:
        return LucideIcons.code;
      case EventCategory.other:
        return LucideIcons.calendar;
    }
  }
}
