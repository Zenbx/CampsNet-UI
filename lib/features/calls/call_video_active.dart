import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import 'dart:async';

class CallVideoActive extends StatefulWidget {
  final String name;

  const CallVideoActive({super.key, required this.name});

  @override
  State<CallVideoActive> createState() => _CallVideoActiveState();
}

class _CallVideoActiveState extends State<CallVideoActive> {
  bool _isMuted = false;
  bool _isCamOff = false;
  bool _controlsVisible = true;
  Timer? _controlsTimer;

  @override
  void initState() {
    super.initState();
    _hideControlsAfterDelay();
  }

  @override
  void dispose() {
    _controlsTimer?.cancel();
    super.dispose();
  }

  void _hideControlsAfterDelay() {
    _controlsTimer?.cancel();
    _controlsTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _controlsVisible = false);
    });
  }

  void _toggleControls() {
    setState(() {
      _controlsVisible = !_controlsVisible;
      if (_controlsVisible) _hideControlsAfterDelay();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        child: Stack(
          children: [
            // Remote User Video (Placeholder)
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/seed/callbg/800/1200', 
                fit: BoxFit.cover,
              ),
            ),

            // Local User Video (Draggable)
            Positioned(
              right: 16,
              top: 60,
              child: Draggable(
                feedback: _buildLocalVideo(isDragging: true),
                childWhenDragging: Container(),
                child: _buildLocalVideo(),
              ),
            ),

            // Controls Overlay
            AnimatedOpacity(
              opacity: _controlsVisible ? 1.0 : 0.0,
              duration: AppDurations.normal,
              child: _buildControls(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocalVideo({bool isDragging = false}) {
    return Material(
      elevation: isDragging ? 8 : 0,
      borderRadius: AppRadius.radiusLG,
      child: Container(
        width: 120,
        height: 180,
        decoration: BoxDecoration(
          borderRadius: AppRadius.radiusLG,
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.radiusLG,
          child: Image.asset(
            'assets/images/profile-pic.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildControls(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Header info
          SafeArea(
            child: Padding(
              padding: AppSpacing.paddingMD,
              child: Text(
                widget.name,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
            ),
          ),
          // Action buttons
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCallButton(context, icon: _isMuted ? LucideIcons.micOff : LucideIcons.mic, label: 'Muet', isActive: _isMuted, onTap: () => setState(() => _isMuted = !_isMuted)),
                _buildCallButton(context, icon: _isCamOff ? LucideIcons.videoOff : LucideIcons.video, label: 'Caméra', isActive: _isCamOff, onTap: () => setState(() => _isCamOff = !_isCamOff)),
                _buildCallButton(context, icon: LucideIcons.rotateCcw, label: 'Retourner', onTap: () {}),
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
