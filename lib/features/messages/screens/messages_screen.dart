import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/message.dart';
import '../widgets/conversation_card.dart'; 
import '../../../shared/widgets/loading_wrapper.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  bool _isSearchActive = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final conversations = MockData.conversations;

    return Scaffold(
      appBar: _isSearchActive ? _buildSearchAppBar(context) : _buildDefaultAppBar(context),
      body: LoadingWrapper(
        child: conversations.isEmpty
            ? _buildEmptyState(context)
            : ListView.separated(
                itemCount: conversations.length,
                separatorBuilder: (context, index) => Divider(
                  indent: AppSpacing.md + 56 + AppSpacing.md,
                  endIndent: AppSpacing.md,
                ),
                itemBuilder: (context, index) {
                  return ConversationCard(conversation: conversations[index]);
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/messages/new');
        },
        child: const Icon(LucideIcons.edit, size: 28),
      ),
    );
  }

  AppBar _buildDefaultAppBar(BuildContext context) {
    return AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.search),
            onPressed: () {
              setState(() {
                _isSearchActive = true;
              });
            },
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      );
  }

  AppBar _buildSearchAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(LucideIcons.arrowLeft),
        onPressed: () {
          setState(() {
            _isSearchActive = false;
            _searchController.clear();
          });
        },
      ),
      title: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Rechercher une conversation...',
          border: InputBorder.none,
        ),
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      actions: [
        IconButton(
          icon: const Icon(LucideIcons.x),
          onPressed: () {
            if (_searchController.text.isEmpty) {
              setState(() {
                _isSearchActive = false;
              });
            } else {
              _searchController.clear();
            }
          },
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.messageSquare,
              size: 64,
              color: colorScheme.secondary,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Aucune conversation',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Appuyez sur le bouton + pour démarrer une nouvelle conversation.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
