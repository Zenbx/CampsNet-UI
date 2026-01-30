import 'user.dart';

class Conversation {
  final String id;
  final String name;
  final bool isGroup;
  final List<ChatParticipant> participants;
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

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'],
      name: json['name'],
      isGroup: json['isGroup'] ?? false,
      participants: (json['participants'] as List?)
              ?.map((p) => ChatParticipant.fromJson(p))
              .toList() ??
          [],
      lastMessage: json['lastMessage'] != null
          ? Message.fromJson(json['lastMessage'])
          : null,
      unreadCount: json['unreadCount'] ?? 0,
      avatarUrl: json['avatarUrl'],
      isPinned: json['isPinned'] ?? false,
    );
  }
}

class ChatParticipant {
  final String id;
  final String pseudo;
  final String? firstName;
  final String? lastName;
  final String? avatarUrl;
  final bool isOnline;

  ChatParticipant({
    required this.id,
    required this.pseudo,
    this.firstName,
    this.lastName,
    this.avatarUrl,
    this.isOnline = false,
  });

  factory ChatParticipant.fromJson(Map<String, dynamic> json) {
    return ChatParticipant(
      id: json['id'],
      pseudo: json['pseudo'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      avatarUrl: json['avatarUrl'],
      isOnline: json['isOnline'] ?? false,
    );
  }

  factory ChatParticipant.fromUser(User user) {
    return ChatParticipant(
      id: user.id,
      pseudo: user.pseudo,
      firstName: user.firstName,
      lastName: user.lastName,
      avatarUrl: user.avatarUrl,
      isOnline: user.isOnline,
    );
  }

  String get fullName =>
      firstName != null && lastName != null ? '$firstName $lastName' : pseudo;
  String get initials => (firstName != null &&
          lastName != null &&
          firstName!.isNotEmpty &&
          lastName!.isNotEmpty)
      ? '${firstName![0]}${lastName![0]}'.toUpperCase()
      : pseudo
          .substring(0, pseudo.length > 2 ? 2 : pseudo.length)
          .toUpperCase();
}

class Message {
  final String id;
  final String senderId;
  final String? senderPseudo;
  final String? senderAvatar;
  final String content;
  final String type; // text, image, file, voice
  final String status; // sent, delivered, read
  final String? mediaUrl;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.senderId,
    this.senderPseudo,
    this.senderAvatar,
    required this.content,
    this.type = 'text',
    this.status = 'sent',
    this.mediaUrl,
    required this.timestamp,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    String sId = '';
    String? sPseudo;
    String? sAvatar;

    if (json['sender'] != null && json['sender'] is Map) {
      sId = json['sender']['id'];
      sPseudo = json['sender']['pseudo'];
      sAvatar = json['sender']['avatarUrl'];
    } else {
      sId = json['senderId'] ?? '';
    }

    return Message(
      id: json['id'],
      senderId: sId,
      senderPseudo: sPseudo,
      senderAvatar: sAvatar,
      content: json['content'] ?? '',
      type: json['type'] ?? 'text',
      status: json['status'] ?? 'sent',
      mediaUrl: json['mediaUrl'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
