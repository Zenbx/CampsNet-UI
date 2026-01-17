import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';

class EditEventScreen extends StatefulWidget {
  final String eventId;

  const EditEventScreen({super.key, required this.eventId});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController _title;
  late TextEditingController _desc;

  @override
  void initState() {
    super.initState();
    final e = MockData.getEventById(widget.eventId);
    _title = TextEditingController(text: e.title);
    _desc = TextEditingController(text: e.description);
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier l\'événement'), actions: [TextButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Événement modifié (mock)'))); Navigator.pop(context); }, child: const Text('Enregistrer'))]),
      body: ListView(padding: AppSpacing.paddingLG, children: [
        TextField(controller: _title, decoration: const InputDecoration(labelText: 'Titre')),
        const SizedBox(height: AppSpacing.md),
        TextField(controller: _desc, decoration: const InputDecoration(labelText: 'Description'), maxLines: 4),
      ]),
    );
  }
}
