import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CommunitySettingsScreen extends StatelessWidget {
  const CommunitySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres de la communauté'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(LucideIcons.pencil),
            title: const Text('Modifier les informations'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(LucideIcons.shield),
            title: const Text('Permissions'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(LucideIcons.userPlus),
            title: const Text('Gérer les invitations'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(LucideIcons.trash2, color: Colors.red),
            title: const Text('Supprimer la communauté', style: TextStyle(color: Colors.red)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
