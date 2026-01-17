import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/community.dart';

/// Section displaying subcommunities within a parent community
class SubcommunitiesSection extends StatelessWidget {
  final Community parentCommunity;
  final List<Community> subcommunities;
  final bool isAdmin;

  const SubcommunitiesSection({
    super.key,
    required this.parentCommunity,
    required this.subcommunities,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with create button
          Row(
            children: [
              Expanded(
                child: Text(
                  'Sous-communautés',
                  style: textTheme.titleLarge?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (isAdmin)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.push(
                      '/communities/create-sub/${parentCommunity.id}',
                    ),
                    borderRadius: AppRadius.radiusFull,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.amberSignature,
                            AppColors.amberDark
                          ],
                        ),
                        borderRadius: AppRadius.radiusFull,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            LucideIcons.plus,
                            size: 16,
                            color: AppColors.primaryDark,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'Créer',
                            style: textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Subcommunities grid
          if (subcommunities.isEmpty)
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: AppRadius.radiusMD,
                border: Border.all(
                  color: isDark
                      ? AppColors.amberSignature.withValues(alpha: 0.2)
                      : AppColors.amberDark.withValues(alpha: 0.1),
                ),
              ),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      LucideIcons.folderOpen,
                      size: 48,
                      color: isDark
                          ? AppColors.textDisabledDark
                          : AppColors.textDisabledLight,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Aucune sous-communauté',
                      style: textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
              ),
              itemCount: subcommunities.length,
              itemBuilder: (context, index) {
                return _SubcommunityCard(
                  subcommunity: subcommunities[index],
                  isDark: isDark,
                );
              },
            ),
        ],
      ),
    );
  }
}

class _SubcommunityCard extends StatefulWidget {
  final Community subcommunity;
  final bool isDark;

  const _SubcommunityCard({
    required this.subcommunity,
    required this.isDark,
  });

  @override
  State<_SubcommunityCard> createState() => _SubcommunityCardState();
}

class _SubcommunityCardState extends State<_SubcommunityCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: AppDurations.fast,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => context.push('/communities/${widget.subcommunity.id}'),
            borderRadius: AppRadius.radiusMD,
            child: Container(
              decoration: BoxDecoration(
                color: widget.isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                borderRadius: AppRadius.radiusMD,
                border: Border.all(
                  color: _isHovered
                      ? AppColors.amberSignature
                      : (widget.isDark
                          ? AppColors.amberSignature.withValues(alpha: 0.2)
                          : AppColors.amberDark.withValues(alpha: 0.1)),
                  width: _isHovered ? 2 : 1,
                ),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: AppColors.amberSignature
                              .withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon with gradient background
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.amberSignature.withValues(alpha: 0.6),
                            AppColors.secondaryDark.withValues(alpha: 0.6),
                          ],
                        ),
                        borderRadius: AppRadius.radiusSM,
                      ),
                      child: const Icon(
                        LucideIcons.users,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),

                    // Name
                    Text(
                      widget.subcommunity.name,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),

                    // Member count
                    Row(
                      children: [
                        Icon(
                          LucideIcons.users,
                          size: 12,
                          color: widget.isDark
                              ? AppColors.amberSignature
                              : AppColors.amberDark,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.subcommunity.memberCount}',
                          style: TextStyle(
                            fontFamily: 'JetBrainsMono',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: widget.isDark
                                ? AppColors.amberSignature
                                : AppColors.amberDark,
                          ),
                        ),
                      ],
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
}
