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
        scale: _isHovered ? 1.02 : 1.0,
        duration: AppDurations.fast,
        curve: AppCurves.standard,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              print('Event card tapped: ${widget.event.id}');
              context.push('/events/${widget.event.id}');
            },
            borderRadius: AppRadius.radiusLG,
            child: Container(
              height: 260,
              decoration: BoxDecoration(
                borderRadius: AppRadius.radiusLG,
                boxShadow: [
                  BoxShadow(
                    color: _isHovered
                        ? AppColors.amberSignature.withValues(alpha: 0.3)
                        : (isDark
                            ? Colors.black.withValues(alpha: 0.4)
                            : Colors.black.withValues(alpha: 0.1)),
                    blurRadius: _isHovered ? 20 : 12,
                    offset: Offset(0, _isHovered ? 8 : 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: AppRadius.radiusLG,
                child: Stack(
                  children: [
                    // Gradient background based on category
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              _getCategoryColor(widget.event.category),
                              _getCategoryColor(widget.event.category)
                                  .withValues(alpha: 0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),

                    // Category icon watermark
                    Positioned(
                      top: -20,
                      right: -20,
                      child: Icon(
                        _getCategoryIcon(widget.event.category),
                        size: 120,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),

                    // Dark overlay for text readability
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.3),
                              Colors.black.withValues(alpha: 0.7),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),

                    // Category badge
                    Positioned(
                      top: AppSpacing.md,
                      right: AppSpacing.md,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: AppRadius.radiusSM,
                          border: Border.all(
                            color: AppColors.amberSignature.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _getCategoryIcon(widget.event.category),
                              size: 14,
                              color: AppColors.amberSignature,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.event.category.displayName,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Registered badge
                    if (widget.isRegistered)
                      Positioned(
                        top: AppSpacing.md,
                        left: AppSpacing.md,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            borderRadius: AppRadius.radiusSM,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.success.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.check,
                                size: 12,
                                color: Colors.white,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Inscrit',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Bottom content
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Event title
                            Text(
                              widget.event.title,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSpacing.sm),

                            // Description
                            Text(
                              widget.event.description,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withValues(alpha: 0.9),
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSpacing.md),

                            // Stats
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
