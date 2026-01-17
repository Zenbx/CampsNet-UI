import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/user.dart';

class ManageMembersScreen extends StatefulWidget {
  const ManageMembersScreen({super.key});

  @override
  State<ManageMembersScreen> createState() => _ManageMembersScreenState();
}

class _ManageMembersScreenState extends State<ManageMembersScreen> {
  final List<User> _members = MockData.users.take(12).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gérer les membres')),
      body: ListView.builder(
        padding: AppSpacing.paddingLG,
        itemCount: _members.length,
        itemBuilder: (context, index) {
          final user = _members[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: user.avatarUrl != null ? NetworkImage(user.avatarUrl!) : null,
              child: user.avatarUrl == null ? Text(user.initials) : null,
            ),
            title: Text(user.fullName),
            subtitle: Text(user.role.displayName),
            onTap: () => _showMemberActions(context, user),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/communities/add-member'),
        child: const Icon(LucideIcons.userPlus),
      ),
    );
  }

  void _showMemberActions(BuildContext context, User user) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(LucideIcons.userCheck),
              title: const Text('Changer le rôle'),
              onTap: () {
                Navigator.pop(ctx);
                // TODO: Show role change dialog
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.trash2, color: Colors.red),
              title: const Text('Supprimer le membre', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membre supprimé (mock)')));
              },
            ),
          ],
        );
      },
    );
  }
}
