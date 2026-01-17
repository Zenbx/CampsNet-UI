import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

class CallAudioIncoming extends StatelessWidget {
  final String name;

  const CallAudioIncoming({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 64, backgroundColor: AppColors.amberSignature.withOpacity(0.2), child: const Icon(LucideIcons.phone, size: 48, color: AppColors.amberSignature)),
            const SizedBox(height: AppSpacing.lg),
            Text(name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.amberSignature)),
            const SizedBox(height: AppSpacing.sm),
            const Text('Appel audio entrant...', style: TextStyle(color: AppColors.textSecondaryDark)),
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
                onPressed: () => context.go('/call/audio/active/$name'),
                child: const Icon(LucideIcons.phone),
              ),
            ])
          ],
        ),
      ),
    );
  }
}
