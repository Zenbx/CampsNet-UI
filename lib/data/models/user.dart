class User {
  final String id;
  final String firstName;
  final String lastName;
  final String pseudo;
  final UserRole role;
  final String? avatarUrl;
  final String? bio;
  final String? coverImageUrl;
  final DateTime joinedAt;
  final bool isOnline;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.pseudo,
    required this.role,
    this.avatarUrl,
    this.bio,
    this.coverImageUrl,
    required this.joinedAt,
    this.isOnline = false,
  });

  String get fullName => '$firstName $lastName';
  String get initials => '${firstName[0]}${lastName[0]}'.toUpperCase();

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      pseudo: json['pseudo'],
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.student,
      ),
      avatarUrl: json['avatarUrl'],
      bio: json['bio'],
      coverImageUrl: json['coverImageUrl'],
      joinedAt: DateTime.parse(json['joinedAt']),
      isOnline: json['isOnline'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'pseudo': pseudo,
      'role': role.name,
      'avatarUrl': avatarUrl,
      'bio': bio,
      'coverImageUrl': coverImageUrl,
      'joinedAt': joinedAt.toIso8601String(),
      'isOnline': isOnline,
    };
  }
}

enum UserRole {
  student,
  teacher,
  admin,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Étudiant';
      case UserRole.teacher:
        return 'Enseignant';
      case UserRole.admin:
        return 'Administration';
    }
  }
}
