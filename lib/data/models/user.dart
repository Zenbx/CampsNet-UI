class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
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
    required this.email,
    required this.role,
    this.avatarUrl,
    this.bio,
    this.coverImageUrl,
    required this.joinedAt,
    this.isOnline = false,
  });

  String get fullName => '$firstName $lastName';
  String get initials => '${firstName[0]}${lastName[0]}'.toUpperCase();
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
