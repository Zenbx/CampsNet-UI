enum CommunityType {
  public,
  private;

  String get displayName {
    switch (this) {
      case CommunityType.public:
        return 'Public';
      case CommunityType.private:
        return 'Privé';
    }
  }
}

enum CommunityCategory {
  academic,
  social,
  sports,
  culture,
  technology,
  other;

  String get displayName {
    switch (this) {
      case CommunityCategory.academic:
        return 'Académique';
      case CommunityCategory.social:
        return 'Social';
      case CommunityCategory.sports:
        return 'Sports';
      case CommunityCategory.culture:
        return 'Culture';
      case CommunityCategory.technology:
        return 'Technologie';
      case CommunityCategory.other:
        return 'Autre';
    }
  }
}

class CommunityCreator {
  final String id;
  final String pseudo;
  final String? avatarUrl;

  CommunityCreator({
    required this.id,
    required this.pseudo,
    this.avatarUrl,
  });

  factory CommunityCreator.fromJson(Map<String, dynamic> json) {
    return CommunityCreator(
      id: json['id'],
      pseudo: json['pseudo'],
      avatarUrl: json['avatarUrl'],
    );
  }

  String get fullName => pseudo; // Fallback for UI that expects fullName
}

class Community {
  final String id;
  final String name;
  final String description;
  final CommunityType type;
  final CommunityCategory category;
  final String? iconUrl;
  final String? coverImageUrl;
  final int memberCount;
  final CommunityCreator creator;
  final DateTime createdAt;
  final bool isMember;
  final String? rules;
  final String? parentCommunityId;
  final List<String>? subcommunityIds;

  Community({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.category,
    this.iconUrl,
    this.coverImageUrl,
    this.memberCount = 0,
    required this.creator,
    required this.createdAt,
    this.isMember = false,
    this.rules,
    this.parentCommunityId,
    this.subcommunityIds,
  });

  bool get hasSubcommunities =>
      subcommunityIds != null && subcommunityIds!.isNotEmpty;

  factory Community.fromJson(Map<String, dynamic> json) {
    return Community(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      type: CommunityType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => CommunityType.public,
      ),
      category: CommunityCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => CommunityCategory.other,
      ),
      iconUrl: json['iconUrl'],
      coverImageUrl: json['coverImageUrl'],
      memberCount: json['memberCount'] ?? 0,
      creator: CommunityCreator.fromJson(
          json['creator'] ?? {'id': '', 'pseudo': 'Inconnu'}),
      createdAt: DateTime.parse(json['createdAt']),
      isMember: json['isMember'] ?? false,
      rules: json['rules'],
      parentCommunityId: json['parentCommunityId'],
      subcommunityIds: (json['subcommunityIds'] as List?)?.cast<String>(),
    );
  }
}
