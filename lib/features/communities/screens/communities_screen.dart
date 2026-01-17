import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/community.dart';
import '../widgets/category_chip.dart';
import '../../../shared/widgets/loading_wrapper.dart';

class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen> {
  bool _isSearchActive = false;
  final TextEditingController _searchController = TextEditingController();
  CommunityCategory? _selectedCategory;

  // Mock: User is a member of the first 4 communities
  List<Community> get _myCommunities {
    final communities = MockData.communities.take(4).toList();
    if (_selectedCategory != null) {
      return communities.where((c) => c.category == _selectedCategory).toList();
    }
    return communities;
  }

  List<Community> get _popularCommunities {
    final communities = MockData.communities.skip(4).toList();
    if (_selectedCategory != null) {
      return communities.where((c) => c.category == _selectedCategory).toList();
    }
    return communities;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: LoadingWrapper(
        child: CustomScrollView(
          slivers: [
            // Clean App Bar
            _buildAppBar(context, isDark),

            // Category Filters
            if (!_isSearchActive) _buildCategoryFilters(context),

            // My Communities Section
            if (!_isSearchActive && _myCommunities.isNotEmpty)
              SliverToBoxAdapter(
                child: _buildSectionTitle(context, 'Mes Communautés', isDark),
              ),

            if (!_isSearchActive && _myCommunities.isNotEmpty)
              _buildMyCommunitiesList(isDark), // Changed to List

            // Discover Section
            if (!_isSearchActive)
              SliverToBoxAdapter(
                child: _buildSectionTitle(context, 'Découvrir', isDark),
              ),

            if (!_isSearchActive) _buildDiscoverList(isDark),

            // Empty state
            if (!_isSearchActive &&
                _myCommunities.isEmpty &&
                _popularCommunities.isEmpty)
              SliverFillRemaining(
                child: _buildEmptyState(context),
              ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(context),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isDark) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      surfaceTintColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      elevation: 0,
      title: _isSearchActive
          ? TextField(
              controller: _searchController,
              autofocus: true,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Rechercher...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            )
          : Text(
              'Communautés',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
            ),
      actions: [
        IconButton(
          icon: Icon(
            _isSearchActive ? LucideIcons.x : LucideIcons.search,
            color:
                isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
          onPressed: () {
            setState(() {
              if (_isSearchActive && _searchController.text.isNotEmpty) {
                _searchController.clear();
              } else {
                _isSearchActive = !_isSearchActive;
              }
            });
          },
        ),
        const SizedBox(width: AppSpacing.sm),
      ],
    );
  }

  Widget _buildCategoryFilters(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        height: 40,
        margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          children: [
            CategoryChip(
              category: CommunityCategory.academic,
              isSelected: _selectedCategory == CommunityCategory.academic,
              onTap: () => _toggleCategory(CommunityCategory.academic),
            ),
            const SizedBox(width: AppSpacing.sm),
            CategoryChip(
              category: CommunityCategory.social,
              isSelected: _selectedCategory == CommunityCategory.social,
              onTap: () => _toggleCategory(CommunityCategory.social),
            ),
            const SizedBox(width: AppSpacing.sm),
            CategoryChip(
              category: CommunityCategory.sports,
              isSelected: _selectedCategory == CommunityCategory.sports,
              onTap: () => _toggleCategory(CommunityCategory.sports),
            ),
            const SizedBox(width: AppSpacing.sm),
            CategoryChip(
              category: CommunityCategory.culture,
              isSelected: _selectedCategory == CommunityCategory.culture,
              onTap: () => _toggleCategory(CommunityCategory.culture),
            ),
            const SizedBox(width: AppSpacing.sm),
            CategoryChip(
              category: CommunityCategory.technology,
              isSelected: _selectedCategory == CommunityCategory.technology,
              onTap: () => _toggleCategory(CommunityCategory.technology),
            ),
            const SizedBox(width: AppSpacing.sm),
            CategoryChip(
              category: CommunityCategory.other,
              isSelected: _selectedCategory == CommunityCategory.other,
              onTap: () => _toggleCategory(CommunityCategory.other),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleCategory(CommunityCategory category) {
    setState(() {
      if (_selectedCategory == category) {
        _selectedCategory = null;
      } else {
        _selectedCategory = category;
      }
    });
  }

  Widget _buildSectionTitle(BuildContext context, String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.lg, AppSpacing.md, AppSpacing.sm),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
      ),
    );
  }

  Widget _buildMyCommunitiesList(bool isDark) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final community = _myCommunities[index];
            return _buildCommunityListItem(context, community, isDark);
          },
          childCount: _myCommunities.length,
        ),
      ),
    );
  }

  Widget _buildDiscoverList(bool isDark) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final community = _popularCommunities[index];
            return _buildCommunityListItem(context, community, isDark);
          },
          childCount: _popularCommunities.length,
        ),
      ),
    );
  }

  Widget _buildCommunityListItem(
      BuildContext context, Community community, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: () => context.push('/communities/${community.id}'),
        borderRadius: AppRadius.radiusMD,
        child: Row(
          children: [
            // Avatar
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.surfaceElevatedDark
                    : AppColors.surfaceElevatedLight,
                shape: BoxShape.circle,
                image: community.imageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(community.imageUrl!),
                        fit: BoxFit.cover)
                    : null,
              ),
              child: community.imageUrl == null
                  ? Icon(LucideIcons.users,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight)
                  : null,
            ),
            const SizedBox(width: AppSpacing.md),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    community.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${community.memberCount} membres',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            // Action Icon
            Icon(
              LucideIcons.chevronRight,
              size: 20,
              color: isDark
                  ? AppColors.textDisabledDark
                  : AppColors.textDisabledLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.users,
              size: 48,
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Aucune communauté trouvée',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => context.push('/communities/create'),
      backgroundColor: AppColors.amberSignature,
      child: const Icon(LucideIcons.plus, color: Colors.white),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
