import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../shared/widgets/campus_button.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _textController = TextEditingController();
  bool _canPost = false;
  String? _imagePreviewUrl;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      setState(() {
        _canPost = _textController.text.trim().isNotEmpty || _imagePreviewUrl != null;
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _addMockImage() {
    setState(() {
      _imagePreviewUrl = 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/800/600';
      _canPost = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.x), 
          onPressed: () => context.pop(),
        ),
        title: const Text('Créer une publication'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: CampusButton(
              text: 'Publier',
              onPressed: _canPost ? () { /* TODO: Implement post logic */ context.pop(); } : null,
              variant: ButtonVariant.primary,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: const AssetImage('assets/images/profile-pic.jpg'),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.fullName, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                            // TODO: Add community selector
                            const SizedBox(height: AppSpacing.sm),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                   TextField(
                    controller: _textController,
                    autofocus: true,
                    maxLines: null, 
                    minLines: 5,
                    keyboardType: TextInputType.multiline,
                    decoration: const InputDecoration.collapsed(
                      hintText: 'Exprimez-vous...',
                    ),
                  ),
                  if (_imagePreviewUrl != null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.md),
                      child: ClipRRect(
                        borderRadius: AppRadius.radiusLG,
                        child: Image.network(
                          _imagePreviewUrl!,
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const Divider(),
          // Toolbar
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildToolbarButton(context, icon: LucideIcons.image, label: 'Photo/Vidéo', onPressed: _addMockImage),
                _buildToolbarButton(context, icon: LucideIcons.userPlus, label: 'Mentionner', onPressed: () {}),
                _buildToolbarButton(context, icon: LucideIcons.mapPin, label: 'Lieu', onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onPressed}) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: colorScheme.primary, size: 20),
      label: Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colorScheme.primary)),
    );
  }
}
