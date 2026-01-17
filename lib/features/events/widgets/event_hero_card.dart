import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/event.dart';
import 'event_stats_row.dart';

/// Premium hero card for events with gradient backgrounds and hover effects
class EventHeroCard extends StatefulWidget {
  final Event event;
  final bool isRegistered;

  const EventHeroCard({
    super.key,
    required this.event,
    this.isRegistered = false,
  });

  @override
  State<EventHeroCard> createState() => _EventHeroCardState();
}

class _EventHeroCardState extends State<EventHeroCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.01 : 1.0,
        duration: AppDurations.fast,
        curve: AppCurves.standard,
        child: SizedBox(
          height: 280, // Keeping fixed height but now it has full width
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: AppRadius.radiusLG,
              border: Border.all(
                color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: _isHovered
                      ? Colors.black.withOpacity(0.1)
                      : Colors.transparent,
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  context.push('/events/${widget.event.id}');
                },
                borderRadius: AppRadius.radiusLG,
                child: Row(
                  children: [
                    // 1. Image Area (Left Side - 40%)
                    Expanded(
                      flex: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _getCategoryColor(widget.event.category)
                              .withOpacity(0.1),
                          borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(16)),
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Center(
                              child: Icon(
                                _getCategoryIcon(widget.event.category),
                                size: 64,
                                color: _getCategoryColor(widget.event.category)
                                    .withOpacity(0.5),
                              ),
                            ),
                            // Category Badge
                            Positioned(
                              top: 12,
                              left: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.black.withOpacity(0.7)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  widget.event.category.displayName,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // 2. Content Area (Right Side - 60%)
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.event.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (widget.isRegistered)
                                  Container(
                                    margin: const EdgeInsets.only(left: 8),
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: AppColors.success,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(LucideIcons.check,
                                        size: 12, color: Colors.white),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Text(
                                widget.event.description,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: isDark
                                          ? AppColors.textSecondaryDark
                                          : AppColors.textSecondaryLight,
                                    ),
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 16),
                            EventStatsRow(
                              startTime: widget.event.startTime,
                              location: widget.event.location,
                              participantCount: widget.event.participantCount,
                              maxCapacity: widget.event.maxCapacity,
                              isFull: widget.event.isFull,
                              compact: false,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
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
