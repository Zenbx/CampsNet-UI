import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/post.dart';
import '../widgets/post_card.dart';
import '../widgets/announcement_filter_chip.dart';
import '../widgets/create_announcement_card.dart';
import '../../../shared/widgets/loading_wrapper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearchActive = false;
  final TextEditingController _searchController = TextEditingController();
  AnnouncementType _selectedFilter = AnnouncementType.none;

  void _toggleFilter(AnnouncementType type) {
    setState(() {
      _selectedFilter = type;
    });
  }

  List<Post> get _posts {
    final allPosts = MockData.posts;
    if (_selectedFilter == AnnouncementType.none) {
      return allPosts.where((p) => p.isAnnouncement).toList();
    }
    return allPosts
        .where((p) => p.isAnnouncement && p.announcementType == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: _isSearchActive ? _buildSearchAppBar(context) : _buildDefaultAppBar(context),
      body: LoadingWrapper(
        child: Column(
          children: [
            // Announcement filters
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.1)
                        : AppColors.amberDark.withValues(alpha: 0.1),
                  ),
                ),
              ),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: AnnouncementType.values.map((type) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: AnnouncementFilterChip(
                      type: type,
                      isSelected: _selectedFilter == type,
                      onTap: () => _toggleFilter(type),
                    ),
                  );
                }).toList(),
              ),
            ),

            // Create announcement card (only for authorized users)
            const CreateAnnouncementCard(),

            // Posts list
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                },
                color: AppColors.amberSignature,
                child: ListView.builder(
                  itemCount: _posts.length,
                  itemBuilder: (context, index) {
                    return PostCard(post: _posts[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildDefaultAppBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [colorScheme.primary, AppColors.amberDark],
          ).createShader(bounds),
          child: Text(
            'CampusNet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.plusSquare),
            onPressed: () => context.push('/social-feed'),
          ),
          // NetMind AI button with special gradient effect
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.amberSignature, AppColors.amberDark],
              ),
              shape: BoxShape.circle,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => context.push('/ai-assistant'),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  child: const Icon(
                    LucideIcons.brain,
                    color: AppColors.primaryDark,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.search),
            onPressed: () {
              setState(() {
                _isSearchActive = true;
              });
            },
          ),
          _buildNotificationIcon(context, colorScheme),
          _buildMessagesIcon(context, colorScheme),
          const SizedBox(width: AppSpacing.sm),
        ],
      );
  }

  AppBar _buildSearchAppBar(BuildContext context) {
    return AppBar(
      title: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Rechercher...',
          border: InputBorder.none,
        ),
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      actions: [
        IconButton(
          icon: const Icon(LucideIcons.x),
          onPressed: () {
              if (_searchController.text.isEmpty) {
              setState(() {
                _isSearchActive = false;
              });
            } else {
              _searchController.clear();
            }
          },
        ),
      ],
    );
  }

  Widget _buildNotificationIcon(BuildContext context, ColorScheme colorScheme) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(LucideIcons.bell, size: 26),
          onPressed: () => context.push('/notifications'),
        ),
        Positioned(
          right: 10,
          top: 10,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: colorScheme.error,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessagesIcon(BuildContext context, ColorScheme colorScheme) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(LucideIcons.messageCircle, size: 26),
          onPressed: () => context.push('/messages'),
        ),
        Positioned(
          right: 8,
          top: 10,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: colorScheme.error,
              shape: BoxShape.circle,
              border: Border.all(color: Theme.of(context).appBarTheme.backgroundColor!, width: 2),
            ),
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            child: const Text(
              '3', // Mock unread count
              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
