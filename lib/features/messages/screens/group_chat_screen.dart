import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';

class GroupChatScreen extends StatelessWidget {
  final String groupId;

  const GroupChatScreen({super.key, required this.groupId});

  @override
  Widget build(BuildContext context) {
    final conv = MockData.conversations.firstWhere((c) => c.id == groupId, orElse: () => MockData.conversations.first);

    return Scaffold(
      appBar: AppBar(
        title: Text(conv.name),
        actions: [IconButton(onPressed: () {}, icon: const Icon(LucideIcons.info))],
      ),
      body: Center(child: Text('UI de chat de groupe (mock)')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(LucideIcons.plus),
      ),
    );
  }
}
