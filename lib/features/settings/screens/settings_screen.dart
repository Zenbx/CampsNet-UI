import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        children: [
          _buildSectionTitle(context, 'Général'),
          _buildSettingsTile(context, icon: LucideIcons.user, title: 'Compte', onTap: () {}),
          _buildSettingsTile(context, icon: LucideIcons.fileText, title: 'Consulter vos Notes', onTap: () {}),
          _buildSettingsTile(context, icon: LucideIcons.palette, title: 'Apparence', screen: const AppearanceSettingsScreen()),
          _buildSettingsTile(context, icon: LucideIcons.lock, title: 'Confidentialité', onTap: () {}),
          _buildSettingsTile(context, icon: LucideIcons.archive, title: 'Stockage et données', onTap: () {}),
          const Divider(),
          _buildSectionTitle(context, 'Support'),
          _buildSettingsTile(context, icon: LucideIcons.info, title: 'À propos', subtitle: 'Version 1.0.0', onTap: () {}),
          _buildSettingsTile(context, icon: LucideIcons.helpCircle, title: 'Aide et support', onTap: () {}),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: AppSpacing.horizontalLG,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Se déconnecter'),
                    content: const Text('Voulez-vous vraiment vous déconnecter ? (mock)'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Déconnecter')),
                    ],
                  ),
                );
              },
              child: const Text('Se déconnecter'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: Text(title.toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.primary)),
    );
  }

  Widget _buildSettingsTile(BuildContext context, {required IconData icon, required String title, String? subtitle, VoidCallback? onTap, Widget? screen}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: screen != null ? const Icon(LucideIcons.chevronRight) : null,
      onTap: () {
        if (screen != null) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
        } else if (onTap != null) {
          onTap();
        }
      },
    );
  }
}

// --- Sub-screens for settings ---

class AppearanceSettingsScreen extends ConsumerWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Apparence')),
      body: ListView(
        children: [
          RadioListTile<ThemeMode>(
            title: const Text('Clair'),
            value: ThemeMode.light,
            groupValue: themeMode,
            onChanged: (v) => ref.read(themeProvider.notifier).state = v!,
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Sombre'),
            value: ThemeMode.dark,
            groupValue: themeMode,
            onChanged: (v) => ref.read(themeProvider.notifier).state = v!,
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Système'),
            value: ThemeMode.system,
            groupValue: themeMode,
            onChanged: (v) => ref.read(themeProvider.notifier).state = v!,
          ),
        ],
      ),
    );
  }
}
