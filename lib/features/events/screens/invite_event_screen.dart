import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';

class InviteEventScreen extends StatefulWidget {
  final String eventId;

  const InviteEventScreen({super.key, required this.eventId});

  @override
  State<InviteEventScreen> createState() => _InviteEventScreenState();
}

class _InviteEventScreenState extends State<InviteEventScreen> {
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    final users = MockData.users.where((u) => u.id != MockData.currentUser.id).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Inviter des amis'), actions: [TextButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invitations envoyées (mock)'))); Navigator.pop(context); }, child: const Text('Envoyer'))]),
      body: ListView(
        padding: AppSpacing.paddingLG,
        children: users.map((u) => CheckboxListTile(
          value: _selected.contains(u.id),
          onChanged: (v) => setState(() => v! ? _selected.add(u.id) : _selected.remove(u.id)),
          title: Text(u.fullName),
          secondary: CircleAvatar(child: Text(u.initials)),
        )).toList(),
      ),
    );
  }
}
