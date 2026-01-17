import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/community.dart';

/// Premium Hero Card with glassmorphism and animations
class CommunityHeroCard extends StatefulWidget {
  final Community community;
  final bool showMembers;

  const CommunityHeroCard({
    super.key,
    required this.community,
    this.showMembers = true,
  });

  @override
  State<CommunityHeroCard> createState() => _CommunityHeroCardState();
}

class _CommunityHeroCardState extends State<CommunityHeroCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: AppDurations.normal,
        curve: AppCurves.emphasized,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              print('Card tapped: ${widget.community.id}');
              context.push('/communities/${widget.community.id}');
            },
            borderRadius: AppRadius.radiusLG,
            child: Container(
              height: 240,
              decoration: BoxDecoration(
                borderRadius: AppRadius.radiusLG,
                boxShadow: [
                  BoxShadow(
                    color: _isHovered
                        ? AppColors.amberSignature.withValues(alpha: 0.3)
                        : Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
                    blurRadius: _isHovered ? 20 : 12,
                    offset: Offset(0, _isHovered ? 8 : 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: AppRadius.radiusLG,
                child: Stack(
                  children: [
                    // Background with gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _getCategoryColor(widget.community.category),
                            _getCategoryColor(widget.community.category)
                                .withValues(alpha: 0.7),
                            isDark
                                ? AppColors.primaryDark
                                : AppColors.primaryLight,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          _getCategoryIcon(widget.community.category),
                          size: 80,
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                    ),

                    // Dark overlay gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.8),
                          ],
                          stops: const [0.3, 1.0],
                        ),
                      ),
                    ),

                    // Category badge
                    Positioned(
                      top: AppSpacing.sm,
                      right: AppSpacing.sm,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.amberSignature,
                          borderRadius: AppRadius.radiusSM,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.amberSignature
                                  .withValues(alpha: 0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _getCategoryIcon(widget.community.category),
                              size: 12,
                              color: AppColors.primaryDark,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.community.category.displayName,
                              style: const TextStyle(
                                fontFamily: 'JetBrainsMono',
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Bottom content
                    Positioned(
                      left: AppSpacing.md,
                      right: AppSpacing.md,
                      bottom: AppSpacing.md,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Community name
                          Text(
                            widget.community.name,
                            style: textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),

                          // Description
                          Text(
                            widget.community.description,
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.sm),

                          // Stats only
                          Row(
                            children: [
                              Icon(
                                LucideIcons.users,
                                size: 14,
                                color: AppColors.amberSignature,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${widget.community.memberCount}',
                                style: const TextStyle(
                                  fontFamily: 'JetBrainsMono',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              if (widget.community.type ==
                                  CommunityType.private) ...[
                                const SizedBox(width: AppSpacing.sm),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.amberSignature
                                        .withValues(alpha: 0.2),
                                    borderRadius: AppRadius.radiusSM,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        LucideIcons.lock,
                                        size: 10,
                                        color: AppColors.amberSignature,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Privé',
                                        style: TextStyle(
                                          fontFamily: 'JetBrainsMono',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.amberSignature,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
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
        return const Color(0xFF3B82F6); // Blue
      case CommunityCategory.social:
        return const Color(0xFFEC4899); // Pink
      case CommunityCategory.sports:
        return const Color(0xFFF59E0B); // Orange
      case CommunityCategory.culture:
        return const Color(0xFF8B5CF6); // Purple
      case CommunityCategory.technology:
        return const Color(0xFF10B981); // Green
      case CommunityCategory.other:
        return AppColors.secondaryDark;
    }
  }
}
