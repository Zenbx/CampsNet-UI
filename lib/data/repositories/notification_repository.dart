import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/notification.dart' as model;

class NotificationRepository {
  final ApiClient _apiClient;

  NotificationRepository(this._apiClient);

  Future<Map<String, dynamic>> getNotifications(
      {bool? isRead, int page = 1, int limit = 20}) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (isRead != null) 'isRead': isRead,
      };

      final response = await _apiClient.get(ApiEndpoints.notifications,
          queryParameters: queryParams);
      if (response.data['success']) {
        final data = response.data['data'];
        final List<model.AppNotification> notifications =
            (data['notifications'] as List)
                .map((n) => model.AppNotification.fromJson(n))
                .toList();
        return {
          'notifications': notifications,
          'totalUnread': data['totalUnread'],
        };
      }
    } catch (e) {
      print('Get notifications error: $e');
    }
    return {'notifications': [], 'totalUnread': 0};
  }

  Future<bool> markAsRead(String notificationId) async {
    try {
      final response = await _apiClient
          .put(ApiEndpoints.markNotificationRead(notificationId));
      return response.data['success'];
    } catch (e) {
      print('Mark notification as read error: $e');
      return false;
    }
  }

  Future<int> markAllAsRead() async {
    try {
      final response =
          await _apiClient.put(ApiEndpoints.markAllNotificationsRead);
      if (response.data['success']) {
        return response.data['data']['markedAsRead'] ?? 0;
      }
    } catch (e) {
      print('Mark all notifications as read error: $e');
    }
    return 0;
  }
}

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return NotificationRepository(apiClient);
});
