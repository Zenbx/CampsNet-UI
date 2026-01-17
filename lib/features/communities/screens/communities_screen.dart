import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/community.dart';
import '../widgets/community_hero_card.dart';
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
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: LoadingWrapper(
        child: CustomScrollView(
          slivers: [
            // Premium App Bar
            _buildAppBar(context, isDark),

            // Stats Header
            if (!_isSearchActive) _buildStatsHeader(context, isDark),

            // Category Filters
            if (!_isSearchActive) _buildCategoryFilters(context),

            // My Communities Section
            if (!_isSearchActive && _myCommunities.isNotEmpty)
              SliverToBoxAdapter(
                child: _buildSectionTitle(context, 'Mes Communautés', isDark),
              ),

            if (!_isSearchActive && _myCommunities.isNotEmpty)
              _buildMyCommunitiesGrid(),

            // Discover Section
            if (!_isSearchActive)
              SliverToBoxAdapter(
                child: _buildSectionTitle(context, 'Découvrir', isDark),
              ),

            if (!_isSearchActive) _buildDiscoverList(),

            // Empty state
            if (!_isSearchActive && _myCommunities.isEmpty && _popularCommunities.isEmpty)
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
      expandedHeight: _isSearchActive ? 0 : 120,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      elevation: 0,
      flexibleSpace: _isSearchActive
          ? null
          : FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: AppSpacing.md, bottom: AppSpacing.md),
              title: Text(
                'Communautés',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.amberSignature.withValues(alpha: 0.1),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
      title: _isSearchActive
          ? TextField(
              controller: _searchController,
              autofocus: true,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Rechercher une communauté...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            )
          : null,
      leading: _isSearchActive
          ? IconButton(
              icon: const Icon(LucideIcons.arrowLeft),
              onPressed: () {
                setState(() {
                  _isSearchActive = false;
                  _searchController.clear();
                });
              },
            )
          : null,
      actions: [
        if (!_isSearchActive)
          IconButton(
            icon: const Icon(LucideIcons.search),
            onPressed: () {
              setState(() {
                _isSearchActive = true;
              });
            },
          ),
        if (_isSearchActive)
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
        const SizedBox(width: AppSpacing.xs),
      ],
    );
  }

  Widget _buildStatsHeader(BuildContext context, bool isDark) {
    final totalCommunities = MockData.communities.length;
    final myCommunities = MockData.communities.take(4).length;

    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.amberSignature.withValues(alpha: 0.2),
              AppColors.secondaryDark.withValues(alpha: 0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: AppRadius.radiusLG,
          border: Border.all(
            color: AppColors.amberSignature.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(
              context,
              icon: LucideIcons.users,
              value: myCommunities.toString(),
              label: 'Rejointes',
              isDark: isDark,
            ),
            Container(
              height: 40,
              width: 1,
              color: AppColors.amberSignature.withValues(alpha: 0.3),
            ),
            _buildStatItem(
              context,
              icon: LucideIcons.compass,
              value: totalCommunities.toString(),
              label: 'Disponibles',
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
    required bool isDark,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 28,
          color: AppColors.amberSignature,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
        ),
      ],
    );
  }

  Widget _buildCategoryFilters(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        height: 50,
        margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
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
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lg, AppSpacing.md, AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.amberSignature, AppColors.amberDark],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: AppRadius.radiusFull,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyCommunitiesGrid() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 0.75,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final community = _myCommunities[index];
            return CommunityHeroCard(community: community);
          },
          childCount: _myCommunities.length,
        ),
      ),
    );
  }

  Widget _buildDiscoverList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final community = _popularCommunities[index];
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              child: CommunityHeroCard(community: community),
            );
          },
          childCount: _popularCommunities.length,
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
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.amberSignature.withValues(alpha: 0.2),
                    AppColors.secondaryDark.withValues(alpha: 0.2),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.users,
                size: 64,
                color: AppColors.amberSignature,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Aucune communauté trouvée',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Créez une communauté ou explorez les catégories pour commencer.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB(BuildContext context) {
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
          onTap: () => context.push('/communities/create'),
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.plus,
                    size: 20,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Créer',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
