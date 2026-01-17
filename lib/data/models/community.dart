import 'user.dart';

class Community {
  final String id;
  final String name;
  final String description;
  final CommunityType type;
  final String? coverImageUrl;
  final String? iconUrl;
  final int memberCount;
  final DateTime createdAt;
  final User creator;
  final CommunityCategory category;
  final String? rules;
  final String? parentCommunityId;
  final List<String>? subcommunityIds;

  Community({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    this.coverImageUrl,
    this.iconUrl,
    required this.memberCount,
    required this.createdAt,
    required this.creator,
    required this.category,
    this.rules,
    this.parentCommunityId,
    this.subcommunityIds,
  });

  bool get isSubcommunity => parentCommunityId != null;
  bool get hasSubcommunities =>
      subcommunityIds != null && subcommunityIds!.isNotEmpty;

  // Helper for UI
  String? get imageUrl => iconUrl;
}

enum CommunityType {
  public,
  private,
}

enum CommunityCategory {
  academic,
  social,
  sports,
  culture,
  technology,
  other,
}

extension CommunityTypeExtension on CommunityType {
  String get displayName {
    switch (this) {
      case CommunityType.public:
        return 'Public';
      case CommunityType.private:
        return 'Privé';
    }
  }
}

extension CommunityCategoryExtension on CommunityCategory {
  String get displayName {
    switch (this) {
      case CommunityCategory.academic:
        return 'Académique';
      case CommunityCategory.social:
        return 'Social';
      case CommunityCategory.sports:
        return 'Sport';
      case CommunityCategory.culture:
        return 'Culture';
      case CommunityCategory.technology:
        return 'Technologie';
      case CommunityCategory.other:
        return 'Autre';
    }
  }
}

class CommunityMember {
  final User user;
  final CommunityRole role;
  final DateTime joinedAt;

  CommunityMember({
    required this.user,
    required this.role,
    required this.joinedAt,
  });
}

enum CommunityRole {
  admin,
  moderator,
  member,
}

extension CommunityRoleExtension on CommunityRole {
  String get displayName {
    switch (this) {
      case CommunityRole.admin:
        return 'Administrateur';
      case CommunityRole.moderator:
        return 'Modérateur';
      case CommunityRole.member:
        return 'Membre';
    }
  }
}
