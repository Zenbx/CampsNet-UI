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
    final events =
        MockData.events.where((e) => e.status == EventStatus.upcoming).toList();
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Événements'),
        centerTitle: false,
        backgroundColor:
            isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor:
              isDark ? AppColors.amberSignature : AppColors.amberDark,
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
            // Category filters
            Container(
              height: 40,
              margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/events/create'),
        backgroundColor: AppColors.amberSignature,
        child: const Icon(LucideIcons.plus, color: Colors.white),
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

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: events.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppSpacing.lg),
      itemBuilder: (context, index) {
        return EventHeroCard(
          event: events[index],
          isRegistered: showRegistered,
        );
      },
    );
  }
}
