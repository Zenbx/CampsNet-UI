import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/post.dart';
import 'video_player_widget.dart';

class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late bool _isLiked;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post.isLikedByCurrentUser;
    _likeCount = widget.post.likeCount;
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return 'il y a ${difference.inDays} jours';
    } else if (difference.inHours > 0) {
      return 'il y a ${difference.inHours} heures';
    } else if (difference.inMinutes > 0) {
      return 'il y a ${difference.inMinutes} minutes';
    } else {
      return 'À l\'instant';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(widget.post.author.avatarUrl ?? 'https://picsum.photos/seed/${widget.post.author.id}/300/300'),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    widget.post.author.fullName,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.moreVertical, size: 20),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Media (Image or Video)
          if (widget.post.videoUrl != null)
            VideoPlayerWidget(
              videoUrl: widget.post.videoUrl!,
              height: 400,
            )
          else if (widget.post.imageUrls != null && widget.post.imageUrls!.isNotEmpty)
            Image.network(
              widget.post.imageUrls!.first,
              height: 400,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
            child: Row(
              children: [
                _buildActionButton(context, icon: _isLiked ? LucideIcons.heart : LucideIcons.heart, label: '', isActive: _isLiked, onTap: () {
                  setState(() {
                    _isLiked = !_isLiked;
                    if (_isLiked) _likeCount++; else _likeCount--;
                  });
                }),
                _buildActionButton(context, icon: LucideIcons.messageCircle, label: '', onTap: () => context.push('/post/${widget.post.id}')),
                _buildActionButton(context, icon: LucideIcons.share2, label: '', onTap: () {}),
                const Spacer(),
                _buildActionButton(context, icon: LucideIcons.bookmark, label: '', onTap: () {}), // Save button
              ],
            ),
          ),

          // Likes and Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Aimé par $_likeCount personnes', style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.xs),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '${widget.post.author.fullName} ', style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                      TextSpan(text: widget.post.content, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                InkWell(
                  onTap: () => context.push('/post/${widget.post.id}'),
                  child: Text('Voir les ${widget.post.commentCount} commentaires', style: textTheme.bodySmall?.copyWith(color: Colors.grey)),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(_getTimeAgo(widget.post.createdAt), style: textTheme.bodySmall?.copyWith(color: Colors.grey, fontSize: 10)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, {required IconData icon, String? label, bool isActive = false, required VoidCallback onTap}) {
    final color = isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurface;
    return IconButton(onPressed: onTap, icon: Icon(icon, color: color, size: 24));
  }
}
