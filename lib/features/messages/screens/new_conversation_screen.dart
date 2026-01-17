import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/campus_input.dart';

class NewConversationScreen extends StatelessWidget {
  const NewConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouveau message'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            CampusInput(
              label: 'À :',
              hint: 'Entrez l\'email de l\'utilisateur',
              prefixIcon: const Icon(LucideIcons.search, size: 20),
            ),
            const SizedBox(height: AppSpacing.lg),
            // TODO: Display search results
          ],
        ),
      ),
    );
  }
}
