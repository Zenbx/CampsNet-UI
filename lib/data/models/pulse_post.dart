class PulsePost {
  final String id;
  final String authorId;
  final String? authorPseudo;
  final String? authorAvatar;
  final String content;
  final String? videoUrl;
  final String? thumbnailUrl;
  final String? imageUrl;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final DateTime createdAt;

  PulsePost({
    required this.id,
    required this.authorId,
    this.authorPseudo,
    this.authorAvatar,
    required this.content,
    this.videoUrl,
    this.thumbnailUrl,
    this.imageUrl,
    this.likeCount = 0,
    this.commentCount = 0,
    this.shareCount = 0,
    this.isLiked = false,
    required this.createdAt,
  });

  factory PulsePost.fromJson(Map<String, dynamic> json) {
    final author = json['author'];
    return PulsePost(
      id: json['id'],
      authorId: author != null ? author['id'] : '',
      authorPseudo: author != null ? author['pseudo'] : null,
      authorAvatar: author != null ? author['avatarUrl'] : null,
      content: json['content'] ?? '',
      videoUrl: json['videoUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      imageUrl: json['imageUrl'],
      likeCount: json['likeCount'] ?? 0,
      commentCount: json['commentCount'] ?? 0,
      shareCount: json['shareCount'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class PulseComment {
  final String id;
  final String authorId;
  final String? authorPseudo;
  final String? authorAvatar;
  final String content;
  final int likeCount;
  final DateTime createdAt;

  PulseComment({
    required this.id,
    required this.authorId,
    this.authorPseudo,
    this.authorAvatar,
    required this.content,
    this.likeCount = 0,
    required this.createdAt,
  });

  factory PulseComment.fromJson(Map<String, dynamic> json) {
    final author = json['author'];
    return PulseComment(
      id: json['id'],
      authorId: author != null ? author['id'] : '',
      authorPseudo: author != null ? author['pseudo'] : null,
      authorAvatar: author != null ? author['avatarUrl'] : null,
      content: json['content'] ?? '',
      likeCount: json['likeCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
