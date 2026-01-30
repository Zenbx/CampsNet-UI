import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../data/models/message.dart';
import '../../../shared/widgets/loading_wrapper.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;

  const ChatScreen({super.key, required this.conversationId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  List<Message> get _messages =>
      MockData.getMessagesForConversation(widget.conversationId);

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _isTyping = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    if (_controller.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message envoyé (mock)')),
    );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final conversation = MockData.conversations.firstWhere(
        (c) => c.id == widget.conversationId,
        orElse: () => MockData.conversations.first);

    final messages = _messages;

    // Use darker background for chat to improve contrast
    final Color chatBackgroundColor = isDark
        ? const Color(0xFF050B14)
        : const Color(0xFFE2E8F0); // Darker dark, darker light for contrast

    return Scaffold(
      backgroundColor: chatBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor:
            isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
        titleSpacing: 0,
        leadingWidth: 40,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: Icon(LucideIcons.arrowLeft,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight),
            onPressed: () => context.pop(),
          ),
        ),
        title: InkWell(
          onTap: () {},
          child: Row(
            children: [
              Hero(
                tag: 'avatar_${conversation.id}',
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor:
                      AppColors.amberSignature.withValues(alpha: 0.2),
                  child: conversation.isGroup
                      ? Icon(LucideIcons.users,
                          size: 18, color: AppColors.amberSignature)
                      : Text(
                          conversation.participants
                              .firstWhere(
                                  (u) => u.id != MockData.currentUser.id,
                                  orElse: () => conversation.participants.first)
                              .initials,
                          style: textTheme.titleSmall
                              ?.copyWith(color: AppColors.amberSignature),
                        ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversation.name,
                      style: textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      conversation.isGroup
                          ? '${conversation.participants.length} membres'
                          : 'En ligne',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.video,
                size: 20,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(LucideIcons.phone,
                size: 20,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(LucideIcons.moreVertical,
                size: 20,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight),
            onPressed: () {},
          ),
        ],
      ),
      body: LoadingWrapper(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isMe = msg.senderId == MockData.currentUser.id;
                  final showSenderName = !isMe && conversation.isGroup;

                  bool showDateSeparator = false;
                  if (index == 0) {
                    showDateSeparator = true;
                  } else {
                    final prevMsg = messages[index - 1];
                    if (!_isSameDay(msg.timestamp, prevMsg.timestamp)) {
                      showDateSeparator = true;
                    }
                  }

                  return Column(
                    children: [
                      if (showDateSeparator)
                        _buildDateSeparator(msg.timestamp, isDark),
                      _MessageBubble(
                        message: msg,
                        isMe: isMe,
                        showSenderName: showSenderName,
                        isDark: isDark,
                      ),
                    ],
                  );
                },
              ),
            ),

            // Use seamless input area (same color as background/surface, no border)
            Container(
              padding:
                  const EdgeInsets.only(left: 8, right: 8, bottom: 8, top: 4),
              color:
                  isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
              child: SafeArea(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          // Input background matches container or is slightly lighter/darker but subtle
                          color:
                              isDark ? const Color(0xFF1E293B) : Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          // No shadow/border requested: "ne veut pas de border... doit etre la mm couleur"
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: Icon(LucideIcons.smile,
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight),
                              onPressed: () {},
                            ),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                minLines: 1,
                                maxLines: 5,
                                style: textTheme.bodyMedium,
                                decoration: const InputDecoration(
                                  hintText: 'Message',
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(LucideIcons.paperclip,
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight),
                              onPressed: () {},
                            ),
                            if (!_isTyping)
                              IconButton(
                                icon: Icon(LucideIcons.camera,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight),
                                onPressed: () {},
                              ),
                            const SizedBox(width: 4),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      height: 48,
                      width: 48,
                      decoration: const BoxDecoration(
                        color: AppColors.amberSignature,
                        shape: BoxShape.circle,
                        // Removed shadow for cleaner look if requested, keeping it simple
                      ),
                      child: IconButton(
                        icon: Icon(
                            _isTyping ? LucideIcons.send : LucideIcons.mic,
                            color: Colors.white),
                        onPressed: _isTyping ? _send : () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Widget _buildDateSeparator(DateTime date, bool isDark) {
    final now = DateTime.now();
    final yesterday = DateTime.now().subtract(const Duration(days: 1));

    String dateText;
    if (_isSameDay(date, now)) {
      dateText = "Aujourd'hui";
    } else if (_isSameDay(date, yesterday)) {
      dateText = "Hier";
    } else {
      dateText = "${date.day}/${date.month}/${date.year}";
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withOpacity(0.2)
            : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        dateText,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final Message message;
  final bool isMe;
  final bool showSenderName;
  final bool isDark;

  const _MessageBubble({
    required this.message,
    required this.isMe,
    required this.showSenderName,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // Incoming messages: High contrast background (White/Dark Surface)
    // Outgoing: Amber Signature
    final bgColor = isMe
        ? AppColors.amberSignature
        : (isDark ? const Color(0xFF1E293B) : Colors.white);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4, left: 12, right: 12),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft:
                isMe ? const Radius.circular(18) : const Radius.circular(4),
            bottomRight:
                isMe ? const Radius.circular(4) : const Radius.circular(18),
          ),
          // Add subtle shadow to incoming for better visibility against dark BG
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 2,
              offset: const Offset(0, 1),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showSenderName)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  message.senderPseudo ?? 'Utilisateur',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.amberSignature, // Name in color
                  ),
                ),
              ),
            Text(
              message.content,
              style: TextStyle(
                fontSize: 15,
                height: 1.3,
                color: isMe
                    ? Colors.white
                    : (isDark
                        ? AppColors.textPrimaryDark // standard dark mode white
                        : AppColors.textPrimaryLight),
              ),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  _formatTime(message.timestamp),
                  style: TextStyle(
                    fontSize: 10,
                    color: isMe
                        ? Colors.white.withOpacity(0.7)
                        : (isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.status == 'read'
                        ? LucideIcons.checkCheck
                        : LucideIcons.check,
                    size: 12,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
