import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import 'dart:async';

class CallAudioActive extends StatefulWidget {
  final String name;

  const CallAudioActive({super.key, required this.name});

  @override
  State<CallAudioActive> createState() => _CallAudioActiveState();
}

class _CallAudioActiveState extends State<CallAudioActive> {
  bool _isMuted = false;
  bool _isSpeakerOn = false;
  late Timer _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  String get _durationString {
    final duration = Duration(seconds: _seconds);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xxl),
                  CircleAvatar(radius: 64, backgroundColor: colorScheme.primary.withOpacity(0.2), child: Icon(LucideIcons.user, size: 64, color: colorScheme.primary)),
                  const SizedBox(height: AppSpacing.lg),
                  Text(widget.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
                  const SizedBox(height: AppSpacing.sm),
                  Text(_durationString, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondaryDark)),
                ],
              ),
            ),
            
            // Controls
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCallButton(context, icon: _isMuted ? LucideIcons.micOff : LucideIcons.mic, label: 'Muet', isActive: _isMuted, onTap: () => setState(() => _isMuted = !_isMuted)),
                  _buildCallButton(context, icon: LucideIcons.volume2, label: 'Haut-parleur', isActive: _isSpeakerOn, onTap: () => setState(() => _isSpeakerOn = !_isSpeakerOn)),
                  _buildCallButton(context, icon: LucideIcons.video, label: 'Vidéo', onTap: () {}), // TODO: Switch to video call
                  FloatingActionButton(
                    heroTag: 'hang-up',
                    onPressed: () => context.go('/messages'),
                    backgroundColor: AppColors.error,
                    child: const Icon(LucideIcons.phoneOff, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallButton(BuildContext context, {required IconData icon, required String label, bool isActive = false, required VoidCallback onTap}) {
    final color = isActive ? Theme.of(context).colorScheme.primary : Colors.white;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(onPressed: onTap, icon: Icon(icon, color: color, size: 28)),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: TextStyle(color: color)),
      ],
    );
  }
}
