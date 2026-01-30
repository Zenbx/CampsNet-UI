import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/event.dart';

class EventRepository {
  final ApiClient _apiClient;

  EventRepository(this._apiClient);

  Future<Map<String, dynamic>> getEvents({
    String? status,
    String? category,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (status != null) 'status': status,
        if (category != null) 'category': category,
      };

      final response = await _apiClient.get(ApiEndpoints.events,
          queryParameters: queryParams);
      if (response.data['success']) {
        final data = response.data['data'];
        final List<Event> events =
            (data['events'] as List).map((e) => Event.fromJson(e)).toList();
        return {
          'events': events,
          'pagination': data['pagination'],
        };
      }
    } catch (e) {
      print('Get events error: $e');
    }
    return {'events': [], 'pagination': {}};
  }

  Future<Event?> createEvent({
    required String title,
    required String description,
    required DateTime startTime,
    required DateTime endTime,
    required String location,
    required String category,
    dynamic coverImage,
    int? maxCapacity,
    bool isPrivate = false,
  }) async {
    try {
      final data = {
        'title': title,
        'description': description,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'location': location,
        'category': category,
        if (coverImage != null) 'coverImage': coverImage,
        if (maxCapacity != null) 'maxCapacity': maxCapacity,
        'isPrivate': isPrivate,
      };

      final response =
          await _apiClient.postMultipart(ApiEndpoints.events, data: data);
      if (response.data['success']) {
        return Event.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Create event error: $e');
    }
    return null;
  }

  Future<bool> registerToEvent(String eventId) async {
    try {
      final response =
          await _apiClient.post(ApiEndpoints.eventRegister(eventId));
      return response.data['success'];
    } catch (e) {
      print('Register to event error: $e');
      return false;
    }
  }

  Future<bool> unregisterFromEvent(String eventId) async {
    try {
      final response =
          await _apiClient.delete(ApiEndpoints.eventRegister(eventId));
      return response.data['success'];
    } catch (e) {
      print('Unregister from event error: $e');
      return false;
    }
  }
}

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return EventRepository(apiClient);
});
