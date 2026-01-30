import 'user.dart';
import 'community.dart';

enum AnnouncementType {
  administration,
  club,
  association,
  none;

  String get displayName {
    switch (this) {
      case AnnouncementType.administration:
        return 'Administration';
      case AnnouncementType.club:
        return 'Club';
      case AnnouncementType.association:
        return 'Association';
      case AnnouncementType.none:
        return 'Tous';
    }
  }
}

class Post {
  final String id;
  final User author;
  final Community? community;
  final String content;
  final List<String>? imageUrls;
  final String? videoUrl;
  final DateTime createdAt;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isImportant;
  final bool isAnnouncement;
  final AnnouncementType? announcementType;
  final bool isLikedByCurrentUser;

  Post({
    required this.id,
    required this.author,
    this.community,
    required this.content,
    this.imageUrls,
    this.videoUrl,
    required this.createdAt,
    this.likeCount = 0,
    this.commentCount = 0,
    this.shareCount = 0,
    this.isImportant = false,
    this.isAnnouncement = false,
    this.announcementType,
    this.isLikedByCurrentUser = false,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      author: User.fromJson(json['author']),
      community: json['community'] != null
          ? Community.fromJson(json['community'])
          : null,
      content: json['content'] ?? '',
      imageUrls: json['imageUrls'] != null
          ? List<String>.from(json['imageUrls'])
          : null,
      videoUrl: json['videoUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      likeCount: json['likeCount'] ?? 0,
      commentCount: json['commentCount'] ?? 0,
      shareCount: json['shareCount'] ?? 0,
      isImportant: json['isImportant'] ?? false,
      isAnnouncement: json['isAnnouncement'] ?? false,
      announcementType: json['announcementType'] != null
          ? AnnouncementType.values.firstWhere(
              (e) => e.name == json['announcementType'],
              orElse: () => AnnouncementType.none)
          : null,
      isLikedByCurrentUser: json['isLiked'] ?? false,
    );
  }
}

class Comment {
  final String id;
  final User author;
  final String content;
  final DateTime createdAt;
  final int likeCount;

  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.createdAt,
    this.likeCount = 0,
  });
}
