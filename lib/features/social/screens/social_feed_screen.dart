import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/post.dart';
import '../widgets/social_feed_item.dart';

/// TikTok/Instagram Reels style vertical feed
class SocialFeedScreen extends StatefulWidget {
  const SocialFeedScreen({super.key});

  @override
  State<SocialFeedScreen> createState() => _SocialFeedScreenState();
}

class _SocialFeedScreenState extends State<SocialFeedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<Post> get _feedPosts {
    // Only non-announcement posts (casual content)
    return MockData.posts.where((p) => !p.isAnnouncement).toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      extendBody:
          true, // Allow content behind bottom nav? No, MainLayout handles nav.
      // But MainLayout wraps this. So this Scaffold is inside MainLayout body.
      // We want the video to go edge-to-edge.
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // No back button for main tab
        title: Row(
          children: [
            const Icon(LucideIcons.activity,
                color: AppColors.amberSignature, size: 24),
            const SizedBox(width: 8),
            Text(
              'Pulse',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                letterSpacing: -0.5,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.5),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _feedPosts.length,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        itemBuilder: (context, index) {
          return SocialFeedItem(
            post: _feedPosts[index],
            isActive: _currentPage == index,
          );
        },
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.amberSignature, AppColors.amberDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.amberSignature.withValues(alpha: 0.6),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: () => context.push('/social/create'),
          child: const Icon(
            LucideIcons.plus,
            size: 32,
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }
}
