import 'package:campusnet/data/models/post.dart';
import 'package:campusnet/data/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../main.dart'; // For themeProvider
import '../../../data/models/community.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = MockData.currentUser;
    final myPosts =
        MockData.posts.where((p) => p.author.id == user.id).toList();
    // Mock: user is a member of the first 4 communities
    final myCommunities = MockData.communities.take(4).toList();
    final myEvents =
        MockData.events.where((e) => e.organizerId == user.id).toList();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(user.pseudo,
            style:
                textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: DefaultTabController(
        length: 2, // For Posts and Tagged Posts tabs
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: _buildProfileHeader(context, user, myPosts.length,
                    myEvents.length, myCommunities.length),
              )
            ];
          },
          body: _buildProfileBody(context, myPosts),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, User user, int postCount,
      int eventCount, int communityCount) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: colorScheme.primary.withOpacity(0.5),
                child: const CircleAvatar(
                  radius: 42,
                  backgroundImage: AssetImage('assets/images/profile-pic.jpg'),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn(context,
                        count: '$postCount', label: 'Publications'),
                    _buildStatColumn(context,
                        count: '$eventCount', label: 'Évènements'),
                    _buildStatColumn(context,
                        count: '$communityCount', label: 'Communautés'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(user.fullName,
              style:
                  textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          if (user.bio != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(user.bio!, style: textTheme.bodyMedium),
          ],
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => context.push('/profile/edit'),
              child: const Text('Modifier le profil'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Theme.of(context).dividerColor),
                foregroundColor: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(BuildContext context,
      {required String count, required String label}) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(count,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: textTheme.bodySmall),
      ],
    );
  }

  Widget _buildProfileBody(BuildContext context, List<Post> posts) {
    return Column(
      children: [
        const TabBar(
          tabs: [
            Tab(icon: Icon(LucideIcons.layoutGrid)),
            Tab(icon: Icon(LucideIcons.atSign)),
          ],
        ),
        Expanded(
          child: TabBarView(
            children: [
              _buildPostsGrid(posts, context),
              const Center(
                  child: Text('Publications où vous êtes identifié(e)')),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPostsGrid(List<Post> posts, BuildContext context) {
    if (posts.isEmpty) {
      return const Center(child: Text('Aucune publication pour le moment.'));
    }
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        if (post.imageUrls == null || post.imageUrls!.isEmpty) {
          return Container(
            color: Theme.of(context).dividerColor,
            padding: AppSpacing.paddingSM,
            child: Center(
                child: Text(post.content,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis)),
          );
        }
        return Image.network(
          post.imageUrls!.first,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              color: Theme.of(context).dividerColor,
              child: const Center(child: CircularProgressIndicator()),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Theme.of(context).dividerColor,
              child: const Center(child: Icon(LucideIcons.imageOff)),
            );
          },
        );
      },
    );
  }
}
