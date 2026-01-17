import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final TextEditingController _name = TextEditingController();
  final Set<String> _selected = {};

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final users = MockData.users.where((u) => u.id != MockData.currentUser.id).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un groupe'),
        actions: [TextButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Groupe créé (mock)'))); Navigator.pop(context); }, child: const Text('Créer'))],
      ),
      body: ListView(
        padding: AppSpacing.paddingLG,
        children: [
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Nom du groupe')),
          const SizedBox(height: AppSpacing.md),
          const Text('Sélectionner des participants'),
          const SizedBox(height: AppSpacing.sm),
          ...users.map((u) => CheckboxListTile(
                value: _selected.contains(u.id),
                onChanged: (v) => setState(() => v! ? _selected.add(u.id) : _selected.remove(u.id)),
                title: Text(u.fullName),
                secondary: CircleAvatar(child: Text(u.initials)),
              )),
        ],
      ),
    );
  }
}
