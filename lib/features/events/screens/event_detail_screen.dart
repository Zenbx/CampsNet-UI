import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/event.dart';
import '../../../shared/widgets/loading_wrapper.dart';

class EventDetailScreen extends StatefulWidget {
  final String eventId;

  const EventDetailScreen({super.key, required this.eventId});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final event = MockData.getEventById(widget.eventId);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final dateFormat = DateFormat('EEEE d MMMM yyyy, HH:mm', 'fr_FR');

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: LoadingWrapper(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Clean Image Header
            SliverAppBar(
              expandedHeight: 240,
              pinned: true,
              backgroundColor:
                  isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
              surfaceTintColor:
                  isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.black54 : Colors.white70,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.arrowLeft, size: 20),
                ),
                onPressed: () => context.pop(),
              ),
              actions: [
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.black54 : Colors.white70,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.share, size: 20),
                  ),
                  onPressed: () {},
                ),
                PopupMenuButton<String>(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.black54 : Colors.white70,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.moreVertical, size: 20),
                  ),
                  onSelected: (value) {
                    if (value == 'edit') {
                      context.push('/events/${event.id}/edit');
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Modifier')),
                    const PopupMenuItem(
                        value: 'report', child: Text('Signaler')),
                  ],
                ),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: _getCategoryColor(event.category).withOpacity(0.1),
                    ),
                    Center(
                      child: Icon(
                        _getCategoryIcon(event.category),
                        size: 96,
                        color:
                            _getCategoryColor(event.category).withOpacity(0.3),
                      ),
                    ),
                    // Gradient overlay at bottom for title blend if needed, kept subtle
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      height: 80,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              (isDark
                                      ? AppColors.backgroundDark
                                      : AppColors.backgroundLight)
                                  .withOpacity(0),
                              (isDark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color:
                            _getCategoryColor(event.category).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _getCategoryColor(event.category)
                              .withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        event.category.displayName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _getCategoryColor(event.category),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.md),

                    // Title
                    Text(
                      event.title,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // Key Info Row (Date, Location, Participants)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.surfaceElevatedDark
                            : AppColors.surfaceElevatedLight,
                        borderRadius: AppRadius.radiusMD,
                        border: Border.all(
                          color: isDark
                              ? AppColors.dividerDark
                              : AppColors.dividerLight,
                        ),
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            context,
                            LucideIcons.calendar,
                            dateFormat.format(event.startTime),
                            highlight: true,
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Divider(height: 1),
                          ),
                          _buildDetailRow(
                            context,
                            LucideIcons.mapPin,
                            event.location,
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Divider(height: 1),
                          ),
                          _buildDetailRow(
                            context,
                            LucideIcons.users,
                            '${event.participantCount} participants',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // Description
                    Text(
                      'À propos',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      event.description,
                      style: textTheme.bodyMedium?.copyWith(height: 1.6),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // Action Button (Sticky-ish feel at bottom of content)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.amberSignature,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.radiusMD,
                          ),
                        ),
                        child: const Text(
                          'S\'inscrire',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String text,
      {bool highlight = false}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: highlight
              ? AppColors.amberSignature
              : (isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              fontWeight: highlight ? FontWeight.w600 : FontWeight.normal,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ),
      ],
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
