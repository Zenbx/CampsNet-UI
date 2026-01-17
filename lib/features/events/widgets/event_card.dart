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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dateFormat = DateFormat('EEE d MMM, HH:mm', 'fr_FR');

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: InkWell(
        onTap: () {
          // Navigate to event details
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event image placeholder
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _getCategoryColor(event.category),
                    _getCategoryColor(event.category).withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      _getCategoryIcon(event.category),
                      size: 64,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        event.category.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  if (isRegistered)
                    Positioned(
                      top: AppSpacing.sm,
                      left: AppSpacing.sm,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.check,
                              size: 14,
                              color: colorScheme.onPrimary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Inscrit',
                              style: TextStyle(
                                color: colorScheme.onPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Event info
            Padding(
              padding: AppSpacing.paddingMD,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    event.title,
                    style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Date & Time
                  Row(
                    children: [
                      Icon(
                        LucideIcons.calendar,
                        size: 16,
                        color: textTheme.bodySmall?.color,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        dateFormat.format(event.startTime),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Location
                  Row(
                    children: [
                      Icon(
                        LucideIcons.mapPin,
                        size: 16,
                        color: textTheme.bodySmall?.color,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          event.location,
                          style:
                              textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Participants
                  Row(
                    children: [
                      Icon(
                        LucideIcons.users,
                        size: 16,
                        color: textTheme.bodySmall?.color,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        event.maxCapacity != null
                            ? '${event.participantCount}/${event.maxCapacity} participants'
                            : '${event.participantCount} participants',
                        style: textTheme.bodySmall,
                      ),
                      if (event.isFull) ...[
                        const SizedBox(width: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.error.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Complet',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),

                  // Rating for past events
                  if (event.status == EventStatus.completed &&
                      event.averageRating != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        ...List.generate(5, (index) {
                          return Icon(
                            index < event.averageRating!.floor()
                                ? LucideIcons.star
                                : LucideIcons.star,
                            size: 14,
                            color: index < event.averageRating!.floor()
                                ? AppColors.amberSignature
                                : (isDark
                                    ? AppColors.textDisabledDark
                                    : AppColors.textDisabledLight),
                          );
                        }),
                        const SizedBox(width: 6),
                        Text(
                          event.averageRating!.toStringAsFixed(1),
                          style:
                              textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ],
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
