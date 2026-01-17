import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/post.dart';

/// Screen for creating official announcements (Admin, Club/Association presidents only)
class CreateAnnouncementScreen extends StatefulWidget {
  const CreateAnnouncementScreen({super.key});

  @override
  State<CreateAnnouncementScreen> createState() =>
      _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  final TextEditingController _contentController = TextEditingController();
  AnnouncementType _selectedType = AnnouncementType.administration;
  bool _isImportant = false;
  bool _isPosting = false;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _publish() async {
    if (_contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez saisir un contenu')),
      );
      return;
    }

    setState(() => _isPosting = true);

    // TODO: Implement actual posting logic
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() => _isPosting = false);
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Annonce publiée avec succès')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nouvelle annonce',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isPosting ? null : _publish,
            child: _isPosting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Publier',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.amberSignature
                          : AppColors.amberDark,
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type selector
            Text(
              'Type d\'annonce',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                AnnouncementType.administration,
                AnnouncementType.club,
                AnnouncementType.association,
              ].map((type) {
                final isSelected = _selectedType == type;
                return GestureDetector(
                  onTap: () => setState(() => _selectedType = type),
                  child: AnimatedContainer(
                    duration: AppDurations.fast,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [
                                AppColors.amberSignature,
                                AppColors.amberDark
                              ],
                            )
                          : null,
                      color: isSelected
                          ? null
                          : (isDark
                              ? AppColors.surfaceDark
                              : AppColors.surfaceLight),
                      borderRadius: AppRadius.radiusFull,
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : (isDark
                                ? AppColors.amberSignature
                                    .withValues(alpha: 0.3)
                                : AppColors.amberDark.withValues(alpha: 0.2)),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getTypeIcon(type),
                          size: 16,
                          color: isSelected
                              ? AppColors.primaryDark
                              : (isDark
                                  ? AppColors.amberSignature
                                  : AppColors.amberDark),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          type.displayName,
                          style: TextStyle(
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w500,
                            color: isSelected
                                ? AppColors.primaryDark
                                : (isDark
                                    ? AppColors.textPrimaryDark
                                    : AppColors.textPrimaryLight),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Important toggle
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: AppRadius.radiusMD,
                border: Border.all(
                  color: isDark
                      ? AppColors.amberSignature.withValues(alpha: 0.2)
                      : AppColors.amberDark.withValues(alpha: 0.1),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.megaphone,
                    color: isDark
                        ? AppColors.amberSignature
                        : AppColors.amberDark,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Annonce importante',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Sera mise en avant pour tous',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isImportant,
                    onChanged: (value) => setState(() => _isImportant = value),
                    activeTrackColor: AppColors.amberSignature,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Content input
            Text(
              'Contenu',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _contentController,
              maxLines: 10,
              maxLength: 2000,
              decoration: InputDecoration(
                hintText: 'Écrivez votre annonce ici...',
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.3)
                        : AppColors.amberDark.withValues(alpha: 0.2),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature
                        : AppColors.amberDark,
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Action buttons
            Row(
              children: [
                _buildActionButton(
                  context,
                  icon: LucideIcons.image,
                  label: 'Image',
                  onTap: () {
                    // TODO: Implement image picker
                  },
                ),
                const SizedBox(width: AppSpacing.sm),
                _buildActionButton(
                  context,
                  icon: LucideIcons.paperclip,
                  label: 'Fichier',
                  onTap: () {
                    // TODO: Implement file picker
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.radiusMD,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: AppRadius.radiusMD,
            border: Border.all(
              color: isDark
                  ? AppColors.amberSignature.withValues(alpha: 0.2)
                  : AppColors.amberDark.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color:
                    isDark ? AppColors.amberSignature : AppColors.amberDark,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color:
                      isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getTypeIcon(AnnouncementType type) {
    switch (type) {
      case AnnouncementType.administration:
        return LucideIcons.building;
      case AnnouncementType.club:
        return LucideIcons.users;
      case AnnouncementType.association:
        return LucideIcons.briefcase;
      case AnnouncementType.none:
        return LucideIcons.layoutGrid;
    }
  }
}
