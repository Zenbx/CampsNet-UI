import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/post.dart';
import '../widgets/post_card.dart';
import '../widgets/comment_card.dart';

class PostDetailScreen extends StatefulWidget {
  final String postId;

  const PostDetailScreen({super.key, required this.postId});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController _commentController = TextEditingController();
  final List<Comment> _comments = [];

  @override
  void initState() {
    super.initState();
    // Generate mock comments
    _comments.addAll(_generateMockComments());
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  List<Comment> _generateMockComments() {
    return [
      Comment(
        id: 'c1',
        author: MockData.users[1],
        content: 'Super post ! Très instructif. J\'ai hâte de voir la suite 🔥',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        likeCount: 12,
      ),
      Comment(
        id: 'c2',
        author: MockData.users[2],
        content: 'Merci pour le partage, c\'est exactement ce que je cherchais !',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        likeCount: 8,
      ),
      Comment(
        id: 'c3',
        author: MockData.users[3],
        content: 'Excellent travail ! 👏',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        likeCount: 5,
      ),
      Comment(
        id: 'c4',
        author: MockData.users[4],
        content: 'Est-ce que tu pourrais partager plus de détails sur ce sujet ?',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        likeCount: 3,
      ),
      Comment(
        id: 'c5',
        author: MockData.users[5],
        content: 'Je suis d\'accord avec toi sur ce point. Très pertinent !',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        likeCount: 7,
      ),
    ];
  }

  void _addComment() {
    if (_commentController.text.trim().isEmpty) return;

    setState(() {
      _comments.insert(
        0,
        Comment(
          id: 'c${_comments.length + 1}',
          author: MockData.currentUser,
          content: _commentController.text.trim(),
          createdAt: DateTime.now(),
          likeCount: 0,
        ),
      );
    });
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final post = MockData.posts.firstWhere((p) => p.id == widget.postId);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Publication',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                // Post
                PostCard(post: post),

                const SizedBox(height: AppSpacing.md),

                // Comments header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Row(
                    children: [
                      Text(
                        'Commentaires',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.amberSignature.withValues(alpha: 0.2)
                              : AppColors.amberDark.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_comments.length}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.amberSignature
                                : AppColors.amberDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.sm),

                // Comments list
                if (_comments.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Icon(
                          LucideIcons.messageCircle,
                          size: 48,
                          color: isDark
                              ? AppColors.textDisabledDark
                              : AppColors.textDisabledLight,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Aucun commentaire',
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Soyez le premier à commenter',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? AppColors.textDisabledDark
                                : AppColors.textDisabledLight,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...List.generate(
                    _comments.length,
                    (index) => CommentCard(comment: _comments[index]),
                  ),

                const SizedBox(height: 80), // Space for input
              ],
            ),
          ),
          _buildCommentInput(context, isDark),
        ],
      ),
    );
  }

  Widget _buildCommentInput(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Avatar
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.amberSignature.withValues(alpha: 0.2),
              backgroundImage: MockData.currentUser.avatarUrl != null
                  ? NetworkImage(MockData.currentUser.avatarUrl!)
                  : null,
              child: MockData.currentUser.avatarUrl == null
                  ? Text(
                      MockData.currentUser.initials,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.amberSignature,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: AppSpacing.sm),

            // Input field
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.backgroundDark
                      : const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _commentController,
                  minLines: 1,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Ajouter un commentaire...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: AppSpacing.sm),

            // Send button
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.amberSignature, AppColors.amberDark],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.amberSignature.withValues(alpha: 0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _addComment,
                  borderRadius: BorderRadius.circular(20),
                  child: const Icon(
                    LucideIcons.send,
                    color: AppColors.primaryDark,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
