import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/post.dart';

/// Single item in the vertical social feed (TikTok/Reels style)
class SocialFeedItem extends StatefulWidget {
  final Post post;
  final bool isActive;

  const SocialFeedItem({
    super.key,
    required this.post,
    required this.isActive,
  });

  @override
  State<SocialFeedItem> createState() => _SocialFeedItemState();
}

class _SocialFeedItemState extends State<SocialFeedItem>
    with SingleTickerProviderStateMixin {
  late bool _isLiked;
  late int _likeCount;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post.isLikedByCurrentUser;
    _likeCount = widget.post.likeCount;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    if (widget.isActive) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(SocialFeedItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _animationController.forward();
    } else if (!widget.isActive && oldWidget.isActive) {
      _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}j';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'maintenant';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background media (image or video)
        _buildMediaBackground(),

        // Gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0.3, 0.7, 1.0],
              ),
            ),
          ),
        ),

        // Right side actions
        Positioned(
          right: AppSpacing.md,
          bottom: 100,
          child: _buildActionButtons(),
        ),

        // Bottom user info and caption
        Positioned(
          left: AppSpacing.md,
          right: 80,
          bottom: 80,
          child: _buildUserInfo(),
        ),
      ],
    );
  }

  Widget _buildMediaBackground() {
    if (widget.post.videoUrl != null) {
      // TODO: Implement video player
      return Container(
        color: Colors.black87,
        child: const Center(
          child: Icon(
            LucideIcons.play,
            size: 80,
            color: Colors.white54,
          ),
        ),
      );
    } else if (widget.post.imageUrls != null &&
        widget.post.imageUrls!.isNotEmpty) {
      return Image.network(
        widget.post.imageUrls!.first,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.black87,
            child: const Center(
              child: Icon(
                LucideIcons.image,
                size: 80,
                color: Colors.white54,
              ),
            ),
          );
        },
      );
    } else {
      // Text-only post with gradient background
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.amberSignature.withValues(alpha: 0.4),
              AppColors.secondaryDark.withValues(alpha: 0.6),
              Colors.black87,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Text(
              widget.post.content,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Avatar
        GestureDetector(
          onTap: () => context.push('/profile/${widget.post.author.id}'),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.amberSignature.withValues(alpha: 0.8),
                  AppColors.secondaryDark.withValues(alpha: 0.8),
                ],
              ),
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
            child: widget.post.author.avatarUrl != null
                ? ClipOval(
                    child: Image.network(
                      widget.post.author.avatarUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Icon(
                    LucideIcons.user,
                    color: Colors.white,
                    size: 24,
                  ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),

        // Like button
        _buildActionButton(
          icon: _isLiked ? LucideIcons.heart : LucideIcons.heart,
          label: _formatCount(_likeCount),
          color: _isLiked ? Colors.red : Colors.white,
          onTap: () {
            setState(() {
              _isLiked = !_isLiked;
              if (_isLiked) {
                _likeCount++;
              } else {
                _likeCount--;
              }
            });
          },
        ),
        const SizedBox(height: AppSpacing.lg),

        // Comment button
        _buildActionButton(
          icon: LucideIcons.messageCircle,
          label: _formatCount(widget.post.commentCount),
          onTap: () => context.push('/post/${widget.post.id}'),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Share button
        _buildActionButton(
          icon: LucideIcons.share2,
          label: _formatCount(widget.post.shareCount),
          onTap: () {},
        ),
        const SizedBox(height: AppSpacing.lg),

        // More options
        _buildActionButton(
          icon: LucideIcons.moreVertical,
          label: '',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    Color color = Colors.white,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.3),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildUserInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Username and follow button
        Row(
          children: [
            Expanded(
              child: Text(
                '@${widget.post.author.fullName.toLowerCase().replaceAll(' ', '_')}',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.amberSignature, AppColors.amberDark],
                ),
                borderRadius: AppRadius.radiusSM,
              ),
              child: const Text(
                'Suivre',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),

        // Caption (only for image/video posts)
        if (widget.post.imageUrls != null || widget.post.videoUrl != null)
          Text(
            widget.post.content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
              height: 1.4,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        const SizedBox(height: AppSpacing.xs),

        // Time and community tag
        Row(
          children: [
            Text(
              _getTimeAgo(widget.post.createdAt),
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            if (widget.post.community != null) ...[
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: AppRadius.radiusSM,
                  border: Border.all(
                    color: AppColors.amberSignature.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Text(
                  widget.post.community!.name,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.amberSignature,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
