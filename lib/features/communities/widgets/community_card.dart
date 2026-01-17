import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/community.dart';

class CommunityCard extends StatelessWidget {
  final Community community;

  const CommunityCard({
    super.key,
    required this.community,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/communities/${community.id}');
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary.withOpacity(0.5),
                    colorScheme.secondary.withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(_getCategoryIcon(community.category), size: 40, color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    community.name,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(LucideIcons.users, size: 12, color: textTheme.bodySmall?.color),
                      const SizedBox(width: AppSpacing.xs),
                      Text('${community.memberCount} membres', style: textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
          ],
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
}
