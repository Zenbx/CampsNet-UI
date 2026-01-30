class AppNotification {
  final String id;
  final String type; // like, comment, event_invite, etc.
  final String title;
  final String body;
  final bool isRead;
  final NotificationUser? relatedUser;
  final String? relatedItemId;
  final String? relatedItemType;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.isRead = false,
    this.relatedUser,
    this.relatedItemId,
    this.relatedItemType,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      body: json['body'],
      isRead: json['isRead'] ?? false,
      relatedUser: json['relatedUser'] != null
          ? NotificationUser.fromJson(json['relatedUser'])
          : null,
      relatedItemId: json['relatedItemId'],
      relatedItemType: json['relatedItemType'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class NotificationUser {
  final String id;
  final String pseudo;
  final String? avatarUrl;

  NotificationUser({
    required this.id,
    required this.pseudo,
    this.avatarUrl,
  });

  factory NotificationUser.fromJson(Map<String, dynamic> json) {
    return NotificationUser(
      id: json['id'],
      pseudo: json['pseudo'],
      avatarUrl: json['avatarUrl'],
    );
  }
}
