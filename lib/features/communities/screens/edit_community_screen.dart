import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/community.dart';

class EditCommunityScreen extends StatefulWidget {
  final String communityId;

  const EditCommunityScreen({super.key, required this.communityId});

  @override
  State<EditCommunityScreen> createState() => _EditCommunityScreenState();
}

class _EditCommunityScreenState extends State<EditCommunityScreen> {
  late TextEditingController _name;
  late TextEditingController _desc;
  bool _isPrivate = false;

  @override
  void initState() {
    super.initState();
    final c = MockData.getCommunityById(widget.communityId);
    _name = TextEditingController(text: c.name);
    _desc = TextEditingController(text: c.description);
    _isPrivate = c.type == CommunityType.private;
  }

  @override
  void dispose() {
    _name.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier la communauté'), actions: [TextButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Modifications enregistrées (mock)'))); Navigator.pop(context); }, child: const Text('Enregistrer'))]),
      body: ListView(padding: AppSpacing.paddingLG, children: [
        TextField(controller: _name, decoration: const InputDecoration(labelText: 'Nom')),
        const SizedBox(height: AppSpacing.md),
        TextField(controller: _desc, decoration: const InputDecoration(labelText: 'Description'), maxLines: 4),
        const SizedBox(height: AppSpacing.md),
        SwitchListTile(value: _isPrivate, onChanged: (v) => setState(() => _isPrivate = v), title: const Text('Privée')),
      ]),
    );
  }
}
