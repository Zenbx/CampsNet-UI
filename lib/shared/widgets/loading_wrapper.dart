import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class LoadingWrapper extends StatefulWidget {
  final Widget child;
  final Widget? skeleton;
  final Duration delay;

  const LoadingWrapper({super.key, required this.child, this.skeleton, this.delay = const Duration(milliseconds: 600)});

  @override
  State<LoadingWrapper> createState() => _LoadingWrapperState();
}

class _LoadingWrapperState extends State<LoadingWrapper> {
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _loaded = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return widget.skeleton ?? _defaultSkeleton();
    }

    return Animate(
      child: widget.child,
    ).fade(duration: 300.ms).slideY(begin: 0.02, end: 0);
  }

  Widget _defaultSkeleton() {
    return ListView.separated(
      padding: AppSpacing.paddingLG,
      itemBuilder: (context, index) => _rowSkeleton(),
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemCount: 6,
    );
  }

  Widget _rowSkeleton() {
    return Row(
      children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.surfaceElevatedDark, borderRadius: BorderRadius.circular(12))),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 14, decoration: BoxDecoration(color: AppColors.surfaceElevatedDark, borderRadius: BorderRadius.circular(6))),
              const SizedBox(height: AppSpacing.sm),
              Container(height: 12, width: MediaQuery.of(context).size.width * 0.5, decoration: BoxDecoration(color: AppColors.surfaceElevatedDark, borderRadius: BorderRadius.circular(6))),
            ],
          ),
        ),
      ],
    ).animate().shimmer(duration: 900.ms, color: AppColors.surfaceElevatedLight.withOpacity(0.08));
  }
}
