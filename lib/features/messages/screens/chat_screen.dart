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

    // WhatsApp-style background colors
    final Color chatBackgroundColor =
        isDark ? const Color(0xFF0B141A) : const Color(0xFFEFEFEF);

    return Scaffold(
      backgroundColor: chatBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        leadingWidth: 70,
        titleSpacing: 0,
        leading: Row(
          children: [
            IconButton(
              padding: const EdgeInsets.only(left: 8),
              icon: const Icon(LucideIcons.arrowLeft),
              onPressed: () => context.pop(),
            ),
            const SizedBox(width: 4),
          ],
        ),
        title: InkWell(
          onTap: () {
            // TODO: Open conversation details
          },
          child: Row(
            children: [
              Hero(
                tag: 'avatar_${conversation.id}',
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.amberSignature.withValues(alpha: 0.2),
                  child: conversation.isGroup
                      ? Icon(LucideIcons.users,
                          size: 20, color: AppColors.amberSignature)
                      : Text(
                          conversation.participants
                              .firstWhere((u) => u.id != 'user_1',
                                  orElse: () => MockData.currentUser)
                              .initials,
                          style: textTheme.titleSmall
                              ?.copyWith(color: AppColors.amberSignature),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversation.name,
                      style: textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      conversation.isGroup
                          ? '${conversation.participants.length} membres'
                          : 'En ligne',
                      style: textTheme.bodySmall?.copyWith(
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
            icon: const Icon(LucideIcons.video, size: 22),
            onPressed: () {
              final name = conversation.name;
              context.push('/call/video/incoming/$name');
            },
          ),
          IconButton(
            icon: const Icon(LucideIcons.phone, size: 22),
            onPressed: () {
              final name = conversation.name;
              context.push('/call/audio/incoming/$name');
            },
          ),
          IconButton(
            icon: const Icon(LucideIcons.moreVertical, size: 22),
            onPressed: () {
              // TODO: Open conversation options menu
            },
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
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isMe = msg.sender.id == MockData.currentUser.id;
                  final showSenderName =
                      !isMe && conversation.isGroup;

                  // Check if we need to show date separator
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

            // Input Area - Modern WhatsApp style
            Container(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.backgroundDark
                              : Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: Icon(
                                LucideIcons.smile,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                                size: 24,
                              ),
                              onPressed: () {},
                            ),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                minLines: 1,
                                maxLines: 5,
                                cursorColor: AppColors.amberSignature,
                                style: textTheme.bodyMedium,
                                decoration: const InputDecoration(
                                  hintText: 'Message',
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                LucideIcons.paperclip,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                                size: 22,
                              ),
                              onPressed: () {},
                            ),
                            if (!_isTyping)
                              IconButton(
                                icon: Icon(
                                  LucideIcons.camera,
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                            const SizedBox(width: 4),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Send/Voice button
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.amberSignature,
                            AppColors.amberDark
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.amberSignature
                                .withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _isTyping ? _send : () {},
                          child: Icon(
                            _isTyping ? LucideIcons.send : LucideIcons.mic,
                            color: AppColors.primaryDark,
                            size: 20,
                          ),
                        ),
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
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.backgroundDark.withValues(alpha: 0.7)
                : Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 4,
              ),
            ],
          ),
          child: Text(
            dateText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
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
    return Padding(
      padding: EdgeInsets.only(
        bottom: 4,
        left: isMe ? 48 : 0,
        right: isMe ? 0 : 48,
      ),
      child: Align(
        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: isMe
                ? const LinearGradient(
                    colors: [AppColors.amberSignature, AppColors.amberDark],
                  )
                : null,
            color: isMe
                ? null
                : (isDark ? const Color(0xFF1F2C34) : Colors.white),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: isMe ? const Radius.circular(16) : const Radius.circular(4),
              bottomRight: isMe ? const Radius.circular(4) : const Radius.circular(16),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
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
                    message.sender.fullName,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.amberSignature,
                    ),
                  ),
                ),
              Text(
                message.content,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: isMe
                      ? AppColors.primaryDark
                      : (isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _formatTime(message.timestamp),
                    style: TextStyle(
                      fontSize: 11,
                      color: isMe
                          ? AppColors.primaryDark.withValues(alpha: 0.7)
                          : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight)
                              .withValues(alpha: 0.8),
                    ),
                  ),
                  if (isMe) ...[
                    const SizedBox(width: 4),
                    Icon(
                      message.status == MessageStatus.read
                          ? LucideIcons.checkCheck
                          : LucideIcons.check,
                      size: 14,
                      color: message.status == MessageStatus.read
                          ? AppColors.info
                          : AppColors.primaryDark.withValues(alpha: 0.7),
                    ),
                  ],
                ],
              ),
            ],
          ),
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
