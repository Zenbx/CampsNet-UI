import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/campus_button.dart';
import '../../../shared/widgets/campus_input.dart';

class AddMemberScreen extends StatelessWidget {
  const AddMemberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un membre'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            CampusInput(
              label: 'Email Institutionnel',
              hint: 'Entrez l\'email du membre à ajouter',
              prefixIcon: const Icon(LucideIcons.mail, size: 20),
            ),
            const SizedBox(height: AppSpacing.lg),
            CampusButton(
              text: 'Ajouter le membre',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Invitation envoyée (mock)')),
                );
                context.pop();
              },
            ),
            // TODO: Display search results for users
          ],
        ),
      ),
    );
  }
}
