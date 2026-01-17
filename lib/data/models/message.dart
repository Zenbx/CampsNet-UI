import 'user.dart';

class Message {
  final String id;
  final User sender;
  final String content;
  final DateTime timestamp;
  final MessageType type;
  final MessageStatus status;
  final String? mediaUrl;

  Message({
    required this.id,
    required this.sender,
    required this.content,
    required this.timestamp,
    this.type = MessageType.text,
    this.status = MessageStatus.sent,
    this.mediaUrl,
  });
}

enum MessageType {
  text,
  image,
  file,
  voice,
}

enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
}

class Conversation {
  final String id;
  final String name;
  final bool isGroup;
  final List<User> participants;
  final Message? lastMessage;
  final int unreadCount;
  final String? avatarUrl;
  final bool isPinned;

  Conversation({
    required this.id,
    required this.name,
    required this.isGroup,
    required this.participants,
    this.lastMessage,
    this.unreadCount = 0,
    this.avatarUrl,
    this.isPinned = false,
  });
}
