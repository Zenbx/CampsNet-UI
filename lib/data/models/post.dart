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
