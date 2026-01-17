import 'user.dart';

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String location;
  final User organizer;
  final EventCategory category;
  final String? coverImageUrl;
  final int participantCount;
  final int? maxCapacity;
  final bool isPrivate;
  final EventStatus status;
  final double? averageRating;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.organizer,
    required this.category,
    this.coverImageUrl,
    this.participantCount = 0,
    this.maxCapacity,
    this.isPrivate = false,
    required this.status,
    this.averageRating,
  });

  bool get isFull => maxCapacity != null && participantCount >= maxCapacity!;
}

enum EventCategory {
  academic,
  social,
  sports,
  culture,
  technology,
  other,
}

enum EventStatus {
  upcoming,
  ongoing,
  completed,
  cancelled,
}

extension EventCategoryExtension on EventCategory {
  String get displayName {
    switch (this) {
      case EventCategory.academic:
        return 'Académique';
      case EventCategory.social:
        return 'Social';
      case EventCategory.sports:
        return 'Sport';
      case EventCategory.culture:
        return 'Culture';
      case EventCategory.technology:
        return 'Technologie';
      case EventCategory.other:
        return 'Autre';
    }
  }
}

extension EventStatusExtension on EventStatus {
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

class EventFeedback {
  final String id;
  final User user;
  final Event event;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  EventFeedback({
    required this.id,
    required this.user,
    required this.event,
    required this.rating,
    this.comment,
    required this.createdAt,
  });
}
