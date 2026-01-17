import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/community.dart';
import '../../../data/models/user.dart';
import '../../../shared/widgets/campus_button.dart';
import '../../home/widgets/post_card.dart';
import '../widgets/community_stats_row.dart';
import '../widgets/member_avatar_stack.dart';
import '../widgets/subcommunities_section.dart';

class CommunityDetailScreen extends StatefulWidget {
  final String communityId;

  const CommunityDetailScreen({super.key, required this.communityId});

  @override
  State<CommunityDetailScreen> createState() => _CommunityDetailScreenState();
}

class _CommunityDetailScreenState extends State<CommunityDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isMember = false;
  late ScrollController _scrollController;
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          _scrollOffset = _scrollController.offset;
        });
      });

    final myCommunities = MockData.communities.take(4).toList();
    _isMember = myCommunities.any((c) => c.id == widget.communityId);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final comm = MockData.getCommunityById(widget.communityId);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            _buildParallaxAppBar(context, comm, isDark),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildPublications(comm.id, _isMember),
            _buildDiscussion(comm, _isMember),
            _buildMembers(),
            _buildMedia(),
            _buildAbout(comm, _isMember),
          ],
        ),
      ),
    );
  }

  Widget _buildParallaxAppBar(
      BuildContext context, Community comm, bool isDark) {
    final parallaxOffset = (_scrollOffset * 0.5).clamp(0.0, 200.0);

    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      elevation: 0,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 20),
        ),
        onPressed: () => context.pop(),
      ),
      actions: [
        if (_isMember)
          PopupMenuButton<String>(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.moreVertical,
                  color: Colors.white, size: 20),
            ),
            onSelected: (value) {
              if (value == 'manage') {
                context.push('/communities/${comm.id}/manage');
              } else if (value == 'edit') {
                context.push('/communities/${comm.id}/edit');
              } else if (value == 'create_post') {
                context.push('/home/create-post');
              } else if (value == 'settings') {
                context.push('/communities/${comm.id}/settings');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                  value: 'create_post', child: Text('Créer une publication')),
              const PopupMenuItem(
                  value: 'settings', child: Text('Paramètres')),
              const PopupMenuItem(value: 'edit', child: Text('Modifier')),
              const PopupMenuItem(
                  value: 'manage', child: Text('Gérer les membres')),
              const PopupMenuItem(
                  value: 'leave', child: Text('Quitter la communauté')),
            ],
          ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            // Parallax cover image with gradient
            Transform.translate(
              offset: Offset(0, -parallaxOffset),
              child: Container(
                height: 320 + parallaxOffset,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getCategoryColor(comm.category),
                      _getCategoryColor(comm.category).withValues(alpha: 0.7),
                      isDark ? AppColors.primaryDark : AppColors.primaryLight,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Icon(
                    _getCategoryIcon(comm.category),
                    size: 120,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
              ),
            ),

            // Gradient overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.8),
                    ],
                    stops: const [0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Community info at bottom
            Positioned(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: 80,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.amberSignature,
                      borderRadius: AppRadius.radiusSM,
                    ),
                    child: Text(
                      comm.category.displayName,
                      style: const TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Community name
                  Text(
                    comm.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Stats and members
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommunityStatsRow(
                        memberCount: comm.memberCount,
                        isPrivate: comm.type == CommunityType.private,
                      ),
                      MemberAvatarStack(
                        members: MockData.users.take(5).toList(),
                        maxVisible: 4,
                        size: 36,
                      ),
                    ],
                  ),

                  // Join button for non-members
                  if (!_isMember) ...[
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: CampusButton(
                        text: comm.type == CommunityType.private
                            ? 'Demander à rejoindre'
                            : 'Rejoindre',
                        icon: LucideIcons.userPlus,
                        onPressed: () {
                          setState(() => _isMember = true);
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            indicatorColor: AppColors.amberSignature,
            indicatorWeight: 3,
            labelColor:
                isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            unselectedLabelColor: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            tabs: const [
              Tab(text: 'Publications'),
              Tab(text: 'Discussion'),
              Tab(text: 'Membres'),
              Tab(text: 'Médias'),
              Tab(text: 'À propos'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPublications(String communityId, bool isMember) {
    final posts =
        MockData.posts.where((p) => p.community?.id == communityId).toList();

    if (!isMember) return _buildJoinPrompt(context);

    if (posts.isEmpty) {
      return _buildEmptyTabState(
        context,
        icon: LucideIcons.messageSquare,
        title: 'Aucune publication',
        subtitle: 'Soyez le premier à publier dans cette communauté',
        action: 'Créer une publication',
        onAction: () => context.push('/home/create-post'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return PostCard(post: posts[index]);
      },
    );
  }

  Widget _buildDiscussion(Community community, bool isMember) {
    if (!isMember) return _buildJoinPrompt(context);

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: 20,
            itemBuilder: (context, index) {
              final isMe = index % 3 == 0;
              final user = isMe
                  ? MockData.currentUser
                  : MockData.users[index % 5 + 1];

              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  decoration: BoxDecoration(
                    gradient: isMe
                        ? const LinearGradient(
                            colors: [
                              AppColors.amberSignature,
                              AppColors.amberDark
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isMe
                        ? null
                        : (Theme.of(context).brightness == Brightness.dark
                            ? AppColors.surfaceDark
                            : AppColors.surfaceLight),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(AppSpacing.md),
                      topRight: const Radius.circular(AppSpacing.md),
                      bottomLeft:
                          Radius.circular(isMe ? AppSpacing.md : AppSpacing.xs),
                      bottomRight:
                          Radius.circular(isMe ? AppSpacing.xs : AppSpacing.md),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isMe)
                        Text(
                          user.fullName,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.amberSignature,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      if (!isMe) const SizedBox(height: 4),
                      Text(
                        'Message de test numéro $index',
                        style: TextStyle(
                          color:
                              isMe ? AppColors.primaryDark : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        _buildMessageInput(context),
      ],
    );
  }

  Widget _buildMembers() {
    if (!_isMember) return _buildJoinPrompt(context);

    final members = MockData.users.take(10).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: members.length,
      itemBuilder: (context, index) {
        final user = members[index];
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: AppRadius.radiusMD,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(AppSpacing.md),
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.amberSignature.withValues(alpha: 0.3),
                    AppColors.secondaryDark.withValues(alpha: 0.3),
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  user.initials,
                  style: const TextStyle(
                    color: AppColors.amberSignature,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            title: Text(
              user.fullName,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(user.role.displayName),
            trailing: user.isOnline
                ? Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }

  Widget _buildMedia() {
    if (!_isMember) return _buildJoinPrompt(context);

    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: AppRadius.radiusMD,
            gradient: LinearGradient(
              colors: [
                _getCategoryColor(CommunityCategory.values[index % 6])
                    .withValues(alpha: 0.3),
                Colors.transparent,
              ],
            ),
          ),
          child: Icon(
            LucideIcons.image,
            color: AppColors.amberSignature.withValues(alpha: 0.5),
          ),
        );
      },
    );
  }

  Widget _buildAbout(Community comm, bool isMember) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Description card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: AppRadius.radiusLG,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      LucideIcons.info,
                      color: AppColors.amberSignature,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  comm.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Stats card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: AppRadius.radiusLG,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      LucideIcons.barChart3,
                      color: AppColors.amberSignature,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Statistiques',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                _buildStatRow('Membres', '${comm.memberCount}'),
                _buildStatRow('Type', comm.type.displayName),
                _buildStatRow('Créée le',
                    '${comm.createdAt.day}/${comm.createdAt.month}/${comm.createdAt.year}'),
                _buildStatRow('Créateur', comm.creator.fullName),
              ],
            ),
          ),

          if (isMember && comm.rules != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: AppRadius.radiusLG,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        LucideIcons.shieldCheck,
                        color: AppColors.amberSignature,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Règles de la communauté',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    comm.rules!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],

          // Subcommunities section
          if (comm.hasSubcommunities || isMember) ...[
            const SizedBox(height: AppSpacing.lg),
            SubcommunitiesSection(
              parentCommunity: comm,
              subcommunities: _getSubcommunities(comm),
              isAdmin: _isUserAdmin(comm),
            ),
          ],
        ],
      ),
    );
  }

  List<Community> _getSubcommunities(Community parent) {
    if (parent.subcommunityIds == null || parent.subcommunityIds!.isEmpty) {
      return [];
    }
    // Get subcommunities from mock data
    return MockData.communities
        .where((c) => parent.subcommunityIds!.contains(c.id))
        .toList();
  }

  bool _isUserAdmin(Community comm) {
    // TODO: Replace with actual user role check
    // For now, assume admin if member
    return _isMember;
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildJoinPrompt(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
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
              child: const Icon(
                LucideIcons.lock,
                size: 64,
                color: AppColors.amberSignature,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Contenu privé',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Rejoignez cette communauté pour voir le contenu',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            CampusButton(
              text: 'Demander à rejoindre',
              icon: LucideIcons.userPlus,
              onPressed: () {
                setState(() => _isMember = true);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyTabState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    String? action,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.amberSignature.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (action != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.lg),
              CampusButton(
                text: action,
                onPressed: onAction,
                variant: ButtonVariant.secondary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Envoyer un message...',
                filled: true,
                fillColor:
                    isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusFull,
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.amberSignature, AppColors.amberDark],
              ),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(LucideIcons.send, color: AppColors.primaryDark),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(CommunityCategory category) {
    switch (category) {
      case CommunityCategory.academic:
        return LucideIcons.graduationCap;
      case CommunityCategory.social:
        return LucideIcons.users;
      case CommunityCategory.sports:
        return LucideIcons.trophy;
      case CommunityCategory.culture:
        return LucideIcons.palette;
      case CommunityCategory.technology:
        return LucideIcons.code;
      case CommunityCategory.other:
        return LucideIcons.hash;
    }
  }

  Color _getCategoryColor(CommunityCategory category) {
    switch (category) {
      case CommunityCategory.academic:
        return const Color(0xFF3B82F6);
      case CommunityCategory.social:
        return const Color(0xFFEC4899);
      case CommunityCategory.sports:
        return const Color(0xFFF59E0B);
      case CommunityCategory.culture:
        return const Color(0xFF8B5CF6);
      case CommunityCategory.technology:
        return const Color(0xFF10B981);
      case CommunityCategory.other:
        return AppColors.secondaryDark;
    }
  }
}
