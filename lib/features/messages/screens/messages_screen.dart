import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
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
      appBar: AppBar(
        title: _isSearchActive
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Rechercher une conversation...',
                  border: InputBorder.none,
                ),
                style: Theme.of(context).textTheme.bodyLarge,
              )
            : const Text(
                'Messages',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
        centerTitle: false,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSearchActive ? LucideIcons.x : LucideIcons.search),
            onPressed: () {
              setState(() {
                if (_isSearchActive) {
                  _isSearchActive = false;
                  _searchController.clear();
                } else {
                  _isSearchActive = true;
                }
              });
            },
          ),
          if (!_isSearchActive)
            PopupMenuButton<String>(
              icon: const Icon(LucideIcons.moreVertical),
              onSelected: (value) {
                switch (value) {
                  case 'new':
                    context.push('/messages/new');
                    break;
                  case 'ai':
                    context.push('/ai-assistant');
                    break;
                  case 'settings':
                    // TODO: Settings
                    break;
                }
              },
              itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem<String>(
                    value: 'new',
                    child: Row(
                      children: [
                        Icon(LucideIcons.messageSquarePlus, size: 18),
                        SizedBox(width: 12),
                        Text('Nouveau message'),
                      ],
                    ),
                  ),
                  const PopupMenuItem<String>(
                    value: 'ai',
                    child: Row(
                      children: [
                        Icon(LucideIcons.brain,
                            size: 18, color: AppColors.amberSignature),
                        SizedBox(width: 12),
                        Text('Assistant Campus'),
                      ],
                    ),
                  ),
                  const PopupMenuItem<String>(
                    value: 'settings',
                    child: Row(
                      children: [
                        Icon(LucideIcons.settings, size: 18),
                        SizedBox(width: 12),
                        Text('Paramètres'),
                      ],
                    ),
                  ),
                ];
              },
            ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: LoadingWrapper(
        child: conversations.isEmpty
            ? _buildEmptyState(context)
            : ListView.builder(
                itemCount: conversations.length,
                itemBuilder: (context, index) {
                  return ConversationCard(conversation: conversations[index]);
                },
              ),
      ),
      // FAB can be removed as we added edit button in AppBar for cleaner look,
      // OR kept as a standard FAB. Let's keep it but simple.
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/messages/new'),
        backgroundColor: AppColors.amberSignature,
        elevation: 4,
        child: const Icon(LucideIcons.messageSquare, color: Colors.white),
      ),
    );
  }

  // Helper methods _buildDefaultAppBar and _buildSearchAppBar removed as logic is now inline/simplified

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.messageSquare,
              size: 64,
              color: AppColors.textDisabledLight,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Aucune conversation',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Démarrez une nouvelle conversation avec le bouton +',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
