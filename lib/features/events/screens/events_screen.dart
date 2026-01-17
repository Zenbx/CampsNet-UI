import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/event.dart';
import '../widgets/event_hero_card.dart';
import '../widgets/event_category_chip.dart';
import '../../../shared/widgets/loading_wrapper.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  EventCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleCategory(EventCategory category) {
    setState(() {
      _selectedCategory = _selectedCategory == category ? null : category;
    });
  }

  List<Event> _filterByCategory(List<Event> events) {
    if (_selectedCategory == null) return events;
    return events.where((e) => e.category == _selectedCategory).toList();
  }

  List<Event> get _upcomingEvents {
    final events = MockData.events
        .where((e) => e.status == EventStatus.upcoming)
        .toList();
    return _filterByCategory(events);
  }

  List<Event> get _myEvents {
    // Mock: return first 2 upcoming events as "registered"
    final events = MockData.events
        .where((e) => e.status == EventStatus.upcoming)
        .take(2)
        .toList();
    return _filterByCategory(events);
  }

  List<Event> get _pastEvents {
    final events = MockData.events
        .where((e) => e.status == EventStatus.completed)
        .toList();
    return _filterByCategory(events);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final totalUpcoming = MockData.events.where((e) => e.status == EventStatus.upcoming).length;
    const myEventsCount = 2; // Mock

    return Scaffold(
      appBar: AppBar(
        title: const Text('Événements'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: isDark ? AppColors.amberSignature : AppColors.amberDark,
          labelColor: isDark ? AppColors.amberSignature : AppColors.amberDark,
          unselectedLabelColor: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
          tabs: const [
            Tab(text: 'À venir'),
            Tab(text: 'Mes événements'),
            Tab(text: 'Passés'),
          ],
        ),
      ),
      body: LoadingWrapper(
        child: Column(
          children: [
            // Stats header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.amberSignature.withValues(alpha: 0.2),
                    AppColors.secondaryDark.withValues(alpha: 0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      icon: LucideIcons.calendar,
                      value: '$totalUpcoming',
                      label: 'À venir',
                      isDark: isDark,
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 40,
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.2)
                        : AppColors.amberDark.withValues(alpha: 0.2),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      icon: LucideIcons.checkCircle,
                      value: '$myEventsCount',
                      label: 'Inscrits',
                      isDark: isDark,
                    ),
                  ),
                ],
              ),
            ),

            // Category filters
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: EventCategory.values.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: EventCategoryChip(
                      category: category,
                      isSelected: _selectedCategory == category,
                      onTap: () => _toggleCategory(category),
                    ),
                  );
                }).toList(),
              ),
            ),

            // Tab content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildEventList(_upcomingEvents),
                  _buildEventList(_myEvents, showRegistered: true),
                  _buildEventList(_pastEvents),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildCreateButton(context, isDark),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required bool isDark,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 20,
          color: isDark ? AppColors.amberSignature : AppColors.amberDark,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'JetBrainsMono',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.amberSignature : AppColors.amberDark,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildCreateButton(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.amberSignature, AppColors.amberDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.amberSignature.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/events/create'),
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.plus,
                    size: 20,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                const Text(
                  'Créer',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEventList(List<Event> events, {bool showRegistered = false}) {
    if (events.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.calendar,
              size: 64,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.textDisabledDark
                  : AppColors.textDisabledLight,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Aucun événement',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
      ),
      itemCount: events.length,
      itemBuilder: (context, index) {
        return EventHeroCard(
          event: events[index],
          isRegistered: showRegistered,
        );
      },
    );
  }
}
