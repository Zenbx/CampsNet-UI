import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

/// NetMind AI - L'assistant intelligent de CampusNet
class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Welcome message
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _messages.add(ChatMessage(
          text:
              'Salut! Je suis NetMind, ton assistant intelligent sur CampusNet. Je peux t\'aider avec:\n\n'
              '📚 Informations sur les cours et événements\n'
              '👥 Recommandations de communautés\n'
              '📅 Organisation de ton emploi du temps\n'
              '💡 Conseils académiques\n\n'
              'Comment puis-je t\'aider aujourd\'hui?',
          isUser: false,
          timestamp: DateTime.now(),
        ));
      });
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: text,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isTyping = true;
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate AI response
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _messages.add(ChatMessage(
          text: _generateAIResponse(text),
          isUser: false,
          timestamp: DateTime.now(),
        ));
        _isTyping = false;
      });
      _scrollToBottom();
    }
  }

  String _generateAIResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('cours') ||
        lowerMessage.contains('class') ||
        lowerMessage.contains('programme')) {
      return 'Je peux t\'aider à organiser tes cours! Actuellement, je vois que tu as plusieurs cours cette semaine. Veux-tu que je te suggère un planning optimisé? 📚';
    } else if (lowerMessage.contains('événement') ||
        lowerMessage.contains('event') ||
        lowerMessage.contains('sortie')) {
      return 'Il y a plusieurs événements intéressants à venir! La "Soirée d\'intégration 2024" est prévue bientôt. Je peux aussi te recommander des événements selon tes intérêts. 🎉';
    } else if (lowerMessage.contains('communauté') ||
        lowerMessage.contains('club') ||
        lowerMessage.contains('groupe')) {
      return 'Basé sur ton profil, je te recommande de rejoindre le "Club GI" et la communauté "Tech Enthusiasts". Ces groupes correspondent parfaitement à tes centres d\'intérêt! 👥';
    } else if (lowerMessage.contains('aide') ||
        lowerMessage.contains('help') ||
        lowerMessage.contains('besoin')) {
      return 'Je suis là pour t\'aider! Tu peux me poser des questions sur:\n\n• Tes cours et devoirs\n• Les événements du campus\n• Les communautés à rejoindre\n• Ton emploi du temps\n\nQue veux-tu savoir? 💡';
    } else {
      return 'C\'est une bonne question! Je suis constamment en train d\'apprendre pour mieux t\'assister. N\'hésite pas à me demander des informations sur tes cours, événements ou communautés. Je suis là pour rendre ton expérience CampusNet plus enrichissante! ✨';
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            // Animated AI avatar
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.amberSignature.withValues(
                          alpha: 0.6 + (_pulseController.value * 0.4),
                        ),
                        AppColors.secondaryDark.withValues(
                          alpha: 0.6 + (_pulseController.value * 0.4),
                        ),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.amberSignature.withValues(
                          alpha: 0.3 + (_pulseController.value * 0.3),
                        ),
                        blurRadius: 8 + (_pulseController.value * 8),
                        spreadRadius: _pulseController.value * 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    LucideIcons.brain,
                    color: Colors.white,
                    size: 20,
                  ),
                );
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NetMind AI',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'Assistant intelligent',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.info),
            onPressed: () {
              _showInfoDialog(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.amberSignature.withValues(alpha: 0.3),
                                AppColors.secondaryDark.withValues(alpha: 0.3),
                              ],
                            ),
                          ),
                          child: const Icon(
                            LucideIcons.brain,
                            size: 60,
                            color: AppColors.amberSignature,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Text(
                          'NetMind AI',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Pose-moi n\'importe quelle question',
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: _messages.length + (_isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _messages.length && _isTyping) {
                        return _buildTypingIndicator();
                      }
                      return _MessageBubble(
                        message: _messages[index],
                        isDark: isDark,
                      );
                    },
                  ),
          ),

          // Input area
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              border: Border(
                top: BorderSide(
                  color: isDark
                      ? AppColors.amberSignature.withValues(alpha: 0.1)
                      : AppColors.amberDark.withValues(alpha: 0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: 'Écris ton message...',
                      filled: true,
                      fillColor: isDark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.radiusFull,
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.amberSignature, AppColors.amberDark],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.amberSignature.withValues(alpha: 0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _sendMessage,
                      borderRadius: BorderRadius.circular(28),
                      child: Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        child: const Icon(
                          LucideIcons.send,
                          color: AppColors.primaryDark,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.amberSignature.withValues(alpha: 0.1),
              borderRadius: AppRadius.radiusLG,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) {
                return AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    final delay = index * 0.3;
                    final animValue =
                        (_pulseController.value + delay) % 1.0;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.amberSignature.withValues(
                          alpha: 0.3 + (animValue * 0.7),
                        ),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(LucideIcons.brain, color: AppColors.amberSignature),
            SizedBox(width: AppSpacing.sm),
            Text('NetMind AI'),
          ],
        ),
        content: const Text(
          'NetMind est ton assistant intelligent sur CampusNet. '
          'Il utilise l\'IA pour t\'aider à naviguer dans ton expérience universitaire, '
          'te recommander des événements et communautés pertinents, '
          'et répondre à tes questions académiques.\n\n'
          '💡 Astuce: Sois précis dans tes questions pour obtenir les meilleures réponses!',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isDark;

  const _MessageBubble({
    required this.message,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.amberSignature.withValues(alpha: 0.6),
                    AppColors.secondaryDark.withValues(alpha: 0.6),
                  ],
                ),
              ),
              child: const Icon(
                LucideIcons.brain,
                color: Colors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: message.isUser
                    ? const LinearGradient(
                        colors: [AppColors.amberSignature, AppColors.amberDark],
                      )
                    : null,
                color: message.isUser
                    ? null
                    : (isDark ? AppColors.surfaceDark : AppColors.surfaceLight),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(message.isUser ? 16 : 4),
                  bottomRight: Radius.circular(message.isUser ? 4 : 16),
                ),
                border: message.isUser
                    ? null
                    : Border.all(
                        color: isDark
                            ? AppColors.amberSignature.withValues(alpha: 0.2)
                            : AppColors.amberDark.withValues(alpha: 0.1),
                      ),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: message.isUser
                      ? AppColors.primaryDark
                      : (isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight),
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (message.isUser) ...[
            const SizedBox(width: AppSpacing.sm),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.amberSignature.withValues(alpha: 0.6),
                    AppColors.secondaryDark.withValues(alpha: 0.6),
                  ],
                ),
              ),
              child: const Icon(
                LucideIcons.user,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
