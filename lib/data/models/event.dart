enum EventCategory {
  academic,
  social,
  sports,
  culture,
  technology,
  other;

  String get displayName {
    switch (this) {
      case EventCategory.academic:
        return 'Académique';
      case EventCategory.social:
        return 'Social';
      case EventCategory.sports:
        return 'Sports';
      case EventCategory.culture:
        return 'Culture';
      case EventCategory.technology:
        return 'Technologie';
      case EventCategory.other:
        return 'Autre';
    }
  }
}

enum EventStatus {
  upcoming,
  ongoing,
  completed,
  cancelled;

  String get displayName {
    switch (this) {
      case EventStatus.upcoming:
        return 'À venir';
      case EventStatus.ongoing:
        return 'En cours';
      case EventStatus.completed:
        return 'Terminé';
      case EventStatus.cancelled:
        return 'Annulé';
    }
  }
}

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String location;
  final String organizerId;
  final String? organizerPseudo;
  final String? organizerAvatar;
  final EventCategory category;
  final String? coverImageUrl;
  final int participantCount;
  final int? maxCapacity;
  final bool isPrivate;
  final EventStatus status;
  final double? averageRating;
  final bool isRegistered;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.organizerId,
    this.organizerPseudo,
    this.organizerAvatar,
    required this.category,
    this.coverImageUrl,
    this.participantCount = 0,
    this.maxCapacity,
    this.isPrivate = false,
    required this.status,
    this.averageRating,
    this.isRegistered = false,
  });

  bool get isFull => maxCapacity != null && participantCount >= maxCapacity!;

  factory Event.fromJson(Map<String, dynamic> json) {
    final organizer = json['organizer'];
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      location: json['location'],
      organizerId: organizer != null ? organizer['id'] : '',
      organizerPseudo: organizer != null ? organizer['pseudo'] : null,
      organizerAvatar: organizer != null ? organizer['avatarUrl'] : null,
      category: EventCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => EventCategory.other,
      ),
      coverImageUrl: json['coverImageUrl'],
      participantCount: json['participantCount'] ?? 0,
      maxCapacity: json['maxCapacity'],
      isPrivate: json['isPrivate'] ?? false,
      status: EventStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => EventStatus.upcoming,
      ),
      averageRating: json['averageRating']?.toDouble(),
      isRegistered: json['isRegistered'] ?? false,
    );
  }
}
