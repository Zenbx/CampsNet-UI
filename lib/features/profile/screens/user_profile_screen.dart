import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/user.dart';

class UserProfileScreen extends StatelessWidget {
  final String userId;

  const UserProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final user = MockData.getUserById(userId);
    return Scaffold(
      appBar: AppBar(title: Text(user.fullName)),
      body: ListView(padding: AppSpacing.paddingLG, children: [
        Center(child: CircleAvatar(radius: 48, child: Text(user.initials))),
        const SizedBox(height: AppSpacing.md),
        Text(user.fullName, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(user.role.displayName, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.lg),
        if (user.bio != null) Text(user.bio!),
        const SizedBox(height: AppSpacing.lg),
        ElevatedButton(onPressed: () {}, child: const Text('Envoyer un message')),
      ]),
    );
  }
}
