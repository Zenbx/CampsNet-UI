import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/post.dart';

class AnnouncementRepository {
  final ApiClient _apiClient;

  AnnouncementRepository(this._apiClient);

  Future<Map<String, dynamic>> getAnnouncements({
    String? type,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (type != null) 'type': type,
      };

      final response = await _apiClient.get(ApiEndpoints.announcements,
          queryParameters: queryParams);
      if (response.data['success']) {
        final data = response.data['data'];
        final List<Post> posts =
            (data['posts'] as List).map((p) => Post.fromJson(p)).toList();
        return {
          'posts': posts,
          'pagination': data['pagination'],
        };
      }
    } catch (e) {
      print('Get announcements error: $e');
    }
    return {'posts': [], 'pagination': {}};
  }
}

final announcementRepositoryProvider = Provider<AnnouncementRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return AnnouncementRepository(apiClient);
});
