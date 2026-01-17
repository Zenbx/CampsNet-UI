import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

/// Screen for creating social posts (TikTok/Instagram style content)
class CreateSocialPostScreen extends StatefulWidget {
  const CreateSocialPostScreen({super.key});

  @override
  State<CreateSocialPostScreen> createState() => _CreateSocialPostScreenState();
}

class _CreateSocialPostScreenState extends State<CreateSocialPostScreen> {
  final TextEditingController _captionController = TextEditingController();
  String? _selectedMediaType;
  bool _isPosting = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _publish() async {
    if (_selectedMediaType == null && _captionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Ajoutez du contenu ou sélectionnez un média')),
      );
      return;
    }

    setState(() => _isPosting = true);

    // TODO: Implement actual posting logic
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() => _isPosting = false);
      context.go('/social-feed');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Publication réussie!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(LucideIcons.x, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Nouveau post',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isPosting ? null : _publish,
            child: _isPosting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.amberSignature,
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.amberSignature, AppColors.amberDark],
                      ),
                      borderRadius: AppRadius.radiusSM,
                    ),
                    child: const Text(
                      'Publier',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Media type selection
            const Text(
              'Type de contenu',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            Row(
              children: [
                _buildMediaTypeButton(
                  icon: LucideIcons.image,
                  label: 'Photo',
                  type: 'image',
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                _buildMediaTypeButton(
                  icon: LucideIcons.video,
                  label: 'Vidéo',
                  type: 'video',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                _buildMediaTypeButton(
                  icon: LucideIcons.type,
                  label: 'Texte',
                  type: 'text',
                  gradient: const LinearGradient(
                    colors: [AppColors.amberSignature, AppColors.amberDark],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Media preview area
            if (_selectedMediaType != null)
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: AppRadius.radiusLG,
                  border: Border.all(
                    color: AppColors.amberSignature.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _selectedMediaType == 'image'
                            ? LucideIcons.imagePlus
                            : _selectedMediaType == 'video'
                                ? LucideIcons.video
                                : LucideIcons.fileText,
                        size: 64,
                        color: Colors.white54,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        _selectedMediaType == 'image'
                            ? 'Ajouter une photo'
                            : _selectedMediaType == 'video'
                                ? 'Ajouter une vidéo'
                                : 'Écrire du texte',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Implement media picker
                        },
                        icon: const Icon(LucideIcons.upload),
                        label: const Text('Sélectionner'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.amberSignature,
                          foregroundColor: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: AppSpacing.xl),

            // Caption input
            const Text(
              'Légende',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _captionController,
              maxLines: 5,
              maxLength: 500,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Ajoutez une légende...',
                hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: AppColors.amberSignature.withValues(alpha: 0.3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: const BorderSide(
                    color: AppColors.amberSignature,
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Additional options
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: AppRadius.radiusMD,
              ),
              child: Column(
                children: [
                  _buildOptionRow(
                    icon: LucideIcons.hash,
                    title: 'Ajouter des hashtags',
                    onTap: () {
                      // TODO: Implement hashtag selector
                    },
                  ),
                  Divider(color: Colors.white.withValues(alpha: 0.1)),
                  _buildOptionRow(
                    icon: LucideIcons.users,
                    title: 'Taguer une communauté',
                    onTap: () {
                      // TODO: Implement community selector
                    },
                  ),
                  Divider(color: Colors.white.withValues(alpha: 0.1)),
                  _buildOptionRow(
                    icon: LucideIcons.mapPin,
                    title: 'Ajouter une localisation',
                    onTap: () {
                      // TODO: Implement location picker
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaTypeButton({
    required IconData icon,
    required String label,
    required String type,
    required Gradient gradient,
  }) {
    final isSelected = _selectedMediaType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedMediaType = type),
        child: AnimatedContainer(
          duration: AppDurations.normal,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            gradient: isSelected ? gradient : null,
            color: isSelected ? null : Colors.grey[900],
            borderRadius: AppRadius.radiusMD,
            border: Border.all(
              color: isSelected
                  ? Colors.transparent
                  : AppColors.amberSignature.withValues(alpha: 0.3),
              width: 2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.amberSignature.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.primaryDark : Colors.white70,
                size: 28,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.primaryDark : Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionRow({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.amberSignature,
              size: 20,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
            const Icon(
              LucideIcons.chevronRight,
              color: Colors.white54,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
