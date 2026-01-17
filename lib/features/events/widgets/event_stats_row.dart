import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

/// Compact stats row for event cards showing date, location, and participants
class EventStatsRow extends StatelessWidget {
  final DateTime startTime;
  final String location;
  final int participantCount;
  final int? maxCapacity;
  final bool isFull;
  final bool compact;

  const EventStatsRow({
    super.key,
    required this.startTime,
    required this.location,
    required this.participantCount,
    this.maxCapacity,
    this.isFull = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMM, HH:mm', 'fr_FR');
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : AppColors.textPrimaryLight;
    final secondaryTextColor =
        isDark ? Colors.white70 : AppColors.textSecondaryLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date
        Row(
          children: [
            const Icon(
              LucideIcons.calendar,
              size: 14,
              color: AppColors.amberSignature,
            ),
            const SizedBox(width: 4),
            Text(
              dateFormat.format(startTime),
              style: TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: primaryTextColor,
              ),
            ),
          ],
        ),
        if (!compact) ...[
          const SizedBox(height: AppSpacing.xs),
          // Location
          Row(
            children: [
              const Icon(
                LucideIcons.mapPin,
                size: 14,
                color: AppColors.amberSignature,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  location,
                  style: TextStyle(
                    fontSize: 11,
                    color: secondaryTextColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.xs),
        // Participants
        Row(
          children: [
            const Icon(
              LucideIcons.users,
              size: 14,
              color: AppColors.amberSignature,
            ),
            const SizedBox(width: 4),
            Text(
              maxCapacity != null
                  ? '$participantCount/$maxCapacity'
                  : '$participantCount',
              style: TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: primaryTextColor,
              ),
            ),
            if (isFull) ...[
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.3),
                  borderRadius: AppRadius.radiusSM,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.alertCircle,
                      size: 10,
                      color: AppColors.error,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Complet',
                      style: TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
