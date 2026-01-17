import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _firstName;
  late TextEditingController _lastName;
  late TextEditingController _bio;

  @override
  void initState() {
    super.initState();
    final user = MockData.currentUser;
    _firstName = TextEditingController(text: user.firstName);
    _lastName = TextEditingController(text: user.lastName);
    _bio = TextEditingController(text: user.bio ?? '');
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le profil'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.check),
            onPressed: () {
              // mock save
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil mis à jour (mock)')));
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: ListView(
        padding: AppSpacing.paddingLG,
        children: [
          Center(
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 54,
                  backgroundColor: AppColors.amberSignature.withOpacity(0.2),
                  child: Text(MockData.currentUser.initials, style: const TextStyle(color: AppColors.amberSignature, fontSize: 28, fontWeight: FontWeight.bold)),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: FloatingActionButton.small(
                    onPressed: () {},
                    child: const Icon(LucideIcons.camera),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _firstName,
            decoration: const InputDecoration(labelText: 'Prénom'),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _lastName,
            decoration: const InputDecoration(labelText: 'Nom'),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _bio,
            decoration: const InputDecoration(labelText: 'Bio'),
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}
