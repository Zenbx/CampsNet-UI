import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class CallVideoIncoming extends StatelessWidget {
  final String name;

  const CallVideoIncoming({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: AppColors.primaryDark),
          SafeArea(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.amberSignature)),
              const SizedBox(height: AppSpacing.md),
              const Text('Appel vidéo entrant...', style: TextStyle(color: AppColors.textSecondaryDark)),
              const SizedBox(height: AppSpacing.xl),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                FloatingActionButton(
                  heroTag: 'decline',
                  backgroundColor: Colors.red,
                  onPressed: () => context.pop(),
                  child: const Icon(LucideIcons.phoneOff),
                ),
                const SizedBox(width: AppSpacing.lg),
                FloatingActionButton(
                  heroTag: 'accept',
                  backgroundColor: AppColors.amberSignature,
                  onPressed: () => context.go('/call/video/active/$name'),
                  child: const Icon(LucideIcons.video),
                ),
              ])
            ]),
          )
        ],
      ),
    );
  }
}
