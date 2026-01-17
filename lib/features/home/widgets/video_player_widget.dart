import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';

/// Simple video player widget with play button
/// TODO: Implement actual video playback with video_player package
class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final double? height;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    this.height,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  bool _isPlaying = false;
  bool _showControls = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showControls = !_showControls;
        });
      },
      child: Container(
        height: widget.height ?? 400,
        width: double.infinity,
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Video thumbnail (using a placeholder image)
            Image.network(
              'https://picsum.photos/seed/${widget.videoUrl}/800/600',
              fit: BoxFit.cover,
            ),

            // Dark overlay
            Container(
              color: _isPlaying
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.4),
            ),

            // Play/Pause button
            if (_showControls)
              Center(
                child: AnimatedScale(
                  scale: _isPlaying ? 0.8 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.amberSignature.withValues(alpha: 0.9),
                          AppColors.amberDark.withValues(alpha: 0.9),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.amberSignature.withValues(alpha: 0.5),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _isPlaying = !_isPlaying;
                          });
                          // TODO: Implement video play/pause
                        },
                        customBorder: const CircleBorder(),
                        child: Icon(
                          _isPlaying ? LucideIcons.pause : LucideIcons.play,
                          color: AppColors.primaryDark,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Video indicator badge (top-left)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.video,
                      color: AppColors.amberSignature,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Vidéo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Duration badge (bottom-right)
            if (_showControls)
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '0:45', // Mock duration
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),

            // Progress bar (bottom)
            if (_isPlaying && _showControls)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.amberSignature,
                        AppColors.amberDark,
                      ],
                    ),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: 0.3, // Mock progress
                    alignment: Alignment.centerLeft,
                    child: Container(
                      color: AppColors.amberSignature,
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
