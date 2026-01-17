import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// CampusNet Primary Button with Amber Gradient
/// This is the signature button style that defines CampusNet's identity
class CampusButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final ButtonVariant variant;

  const CampusButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.variant = ButtonVariant.primary,
  });

  @override
  State<CampusButton> createState() => _CampusButtonState();
}

class _CampusButtonState extends State<CampusButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppDurations.fast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _controller, curve: AppCurves.standard),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      _controller.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.onPressed,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: AppDurations.normal,
          curve: AppCurves.standard,
          height: 52,
          decoration: _getDecoration(isDark),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: AppRadius.radiusMD,
              onTap: widget.isLoading ? null : widget.onPressed,
              child: Padding(
                padding: AppSpacing.horizontalLG,
                child: _buildContent(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _getDecoration(bool isDark) {
    switch (widget.variant) {
      case ButtonVariant.primary:
        return BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.amberSignature, AppColors.amberDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: AppRadius.radiusMD,
          boxShadow: _isPressed
              ? AppShadows.level1(isDark)
              : [
                  BoxShadow(
                    color: AppColors.amberSignature.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        );
      case ButtonVariant.secondary:
        return BoxDecoration(
          border: Border.all(color: AppColors.amberSignature, width: 2),
          borderRadius: AppRadius.radiusMD,
          color: Colors.transparent,
        );
      case ButtonVariant.destructive:
        return BoxDecoration(
          color: AppColors.error,
          borderRadius: AppRadius.radiusMD,
          boxShadow: _isPressed
              ? AppShadows.level1(isDark)
              : AppShadows.level2(isDark),
        );
    }
  }

  Widget _buildContent(BuildContext context) {
    final textColor = widget.variant == ButtonVariant.secondary
        ? AppColors.amberSignature
        : (widget.variant == ButtonVariant.destructive
            ? Colors.white
            : AppColors.primaryDark);

    if (widget.isLoading) {
      return Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(textColor),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, color: textColor, size: 20),
          const SizedBox(width: AppSpacing.sm),
        ],
        Text(
          widget.text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

enum ButtonVariant {
  primary,
  secondary,
  destructive,
}
