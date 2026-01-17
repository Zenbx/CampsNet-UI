import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/event.dart';

class EventHistoryScreen extends StatelessWidget {
  const EventHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final past = MockData.events.where((e) => e.status == EventStatus.completed).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Historique des événements')),
      body: ListView.builder(
        padding: AppSpacing.paddingLG,
        itemCount: past.length,
        itemBuilder: (context, index) {
          final e = past[index];
          return ListTile(
            title: Text(e.title),
            subtitle: Text('${e.startTime.toLocal()}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          );
        },
      ),
    );
  }
}
