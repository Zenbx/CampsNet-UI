import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';

class CreateSubcommunityScreen extends StatefulWidget {
  final String parentCommunityId;

  const CreateSubcommunityScreen({
    super.key,
    required this.parentCommunityId,
  });

  @override
  State<CreateSubcommunityScreen> createState() =>
      _CreateSubcommunityScreenState();
}

class _CreateSubcommunityScreenState extends State<CreateSubcommunityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isPrivate = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _createSubcommunity() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement actual subcommunity creation
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sous-communauté créée avec succès!'),
          backgroundColor: AppColors.success,
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final parentCommunity =
        MockData.getCommunityById(widget.parentCommunityId);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Créer une sous-communauté',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            // Parent community info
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
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.amberSignature.withValues(alpha: 0.6),
                          AppColors.secondaryDark.withValues(alpha: 0.6),
                        ],
                      ),
                      borderRadius: AppRadius.radiusSM,
                    ),
                    child: const Icon(
                      LucideIcons.users,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Communauté parent',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          parentCommunity.name,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Name field
            Text(
              'Nom de la sous-communauté',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Ex: 3GI, 4GI, L1...',
                filled: true,
                fillColor:
                    isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.2)
                        : AppColors.amberDark.withValues(alpha: 0.1),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.2)
                        : AppColors.amberDark.withValues(alpha: 0.1),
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
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le nom est requis';
                }
                if (value.length < 2) {
                  return 'Le nom doit contenir au moins 2 caractères';
                }
                return null;
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // Description field
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              maxLength: 500,
              decoration: InputDecoration(
                hintText:
                    'Décrivez brièvement cette sous-communauté...',
                filled: true,
                fillColor:
                    isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.2)
                        : AppColors.amberDark.withValues(alpha: 0.1),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMD,
                  borderSide: BorderSide(
                    color: isDark
                        ? AppColors.amberSignature.withValues(alpha: 0.2)
                        : AppColors.amberDark.withValues(alpha: 0.1),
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
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'La description est requise';
                }
                if (value.length < 10) {
                  return 'La description doit contenir au moins 10 caractères';
                }
                return null;
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // Privacy toggle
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
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: _isPrivate
                          ? AppColors.amberSignature.withValues(alpha: 0.1)
                          : AppColors.success.withValues(alpha: 0.1),
                      borderRadius: AppRadius.radiusSM,
                    ),
                    child: Icon(
                      _isPrivate ? LucideIcons.lock : LucideIcons.globe,
                      color: _isPrivate
                          ? AppColors.amberSignature
                          : AppColors.success,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isPrivate ? 'Privée' : 'Publique',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _isPrivate
                              ? 'Seuls les membres invités peuvent rejoindre'
                              : 'Tout le monde peut rejoindre',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isPrivate,
                    onChanged: (value) => setState(() => _isPrivate = value),
                    activeTrackColor: AppColors.amberSignature,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Info card
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.1),
                borderRadius: AppRadius.radiusMD,
                border: Border.all(
                  color: AppColors.info.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    LucideIcons.info,
                    color: AppColors.info,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Les sous-communautés héritent des paramètres de base de la communauté parent. Vous pourrez personnaliser les détails après la création.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Create button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _createSubcommunity,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.radiusFull,
                  ),
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.amberSignature, AppColors.amberDark],
                    ),
                    borderRadius: AppRadius.radiusFull,
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.plus,
                          color: AppColors.primaryDark,
                          size: 20,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'Créer la sous-communauté',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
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
