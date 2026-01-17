import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/community.dart';
import '../../../shared/widgets/campus_button.dart';
import '../../../shared/widgets/campus_input.dart';

class CreateCommunityScreen extends StatefulWidget {
  const CreateCommunityScreen({super.key});

  @override
  State<CreateCommunityScreen> createState() => _CreateCommunityScreenState();
}

class _CreateCommunityScreenState extends State<CreateCommunityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _rulesController = TextEditingController();

  String? _imagePreviewUrl;
  String? _iconPreviewUrl;
  bool _isPrivate = false;
  CommunityCategory _selectedCategory = CommunityCategory.other;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _rulesController.dispose();
    super.dispose();
  }

  void _addMockImage() {
    setState(() {
      _imagePreviewUrl = 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/1200/800';
    });
  }
  
  void _addMockIcon() {
    setState(() {
      _iconPreviewUrl = 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/300/300';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer une communauté'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: CampusButton(
              text: 'Créer',
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  // TODO: Implement community creation logic
                  context.pop();
                }
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Header
              InkWell(
                onTap: _addMockImage,
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: AppRadius.radiusLG,
                    image: _imagePreviewUrl != null
                        ? DecorationImage(image: NetworkImage(_imagePreviewUrl!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: _imagePreviewUrl == null
                      ? const Center(child: Icon(LucideIcons.imagePlus, size: 48))
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Icon
              Center(
                child: InkWell(
                  onTap: _addMockIcon,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Theme.of(context).dividerColor,
                    backgroundImage: _iconPreviewUrl != null ? NetworkImage(_iconPreviewUrl!) : null,
                    child: _iconPreviewUrl == null ? const Icon(LucideIcons.camera, size: 32) : null,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Name & Description
              CampusInput(label: 'Nom de la communauté', controller: _nameController, validator: (v) => v!.isEmpty ? 'Champ requis' : null),
              const SizedBox(height: AppSpacing.md),
              CampusInput(label: 'Description', controller: _descriptionController, maxLines: 3, validator: (v) => v!.isEmpty ? 'Champ requis' : null),
              const SizedBox(height: AppSpacing.md),
              CampusInput(label: 'Règles (optionnel)', controller: _rulesController, maxLines: 5),
              const SizedBox(height: AppSpacing.lg),

              // Category & Type
              DropdownButtonFormField<CommunityCategory>(
                value: _selectedCategory,
                items: CommunityCategory.values.map((c) => DropdownMenuItem(value: c, child: Text(c.displayName))).toList(),
                onChanged: (v) => setState(() => _selectedCategory = v!),
                decoration: const InputDecoration(labelText: 'Catégorie'),
              ),
              const SizedBox(height: AppSpacing.md),
              SwitchListTile(
                title: const Text('Communauté privée'),
                subtitle: const Text('Seuls les membres invités pourront la voir et y participer.'),
                value: _isPrivate,
                onChanged: (v) => setState(() => _isPrivate = v),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
