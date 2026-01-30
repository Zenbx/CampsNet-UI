import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/pulse_post.dart';

class PulseRepository {
  final ApiClient _apiClient;

  PulseRepository(this._apiClient);

  Future<Map<String, dynamic>> getPulseFeed(
      {int page = 1, int limit = 10}) async {
    try {
      final response =
          await _apiClient.get(ApiEndpoints.pulse, queryParameters: {
        'page': page,
        'limit': limit,
      });
      if (response.data['success']) {
        final data = response.data['data'];
        final List<PulsePost> posts =
            (data['posts'] as List).map((p) => PulsePost.fromJson(p)).toList();
        return {
          'posts': posts,
          'pagination': data['pagination'],
        };
      }
    } catch (e) {
      print('Get pulse feed error: $e');
    }
    return {'posts': [], 'pagination': {}};
  }

  Future<PulsePost?> createPost(String content, dynamic media) async {
    try {
      final response =
          await _apiClient.postMultipart(ApiEndpoints.pulse, data: {
        'content': content,
        'media': media,
      });
      if (response.data['success']) {
        return PulsePost.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Create pulse post error: $e');
    }
    return null;
  }

  Future<bool> likePost(String postId) async {
    try {
      final response = await _apiClient.post(ApiEndpoints.pulseLike(postId));
      return response.data['success'];
    } catch (e) {
      print('Like pulse post error: $e');
      return false;
    }
  }

  Future<bool> unlikePost(String postId) async {
    try {
      final response = await _apiClient.delete(ApiEndpoints.pulseLike(postId));
      return response.data['success'];
    } catch (e) {
      print('Unlike pulse post error: $e');
      return false;
    }
  }

  Future<List<PulseComment>> getComments(String postId,
      {int page = 1, int limit = 20}) async {
    try {
      final response = await _apiClient
          .get(ApiEndpoints.pulseComments(postId), queryParameters: {
        'page': page,
        'limit': limit,
      });
      if (response.data['success']) {
        return (response.data['data'] as List)
            .map((c) => PulseComment.fromJson(c))
            .toList();
      }
    } catch (e) {
      print('Get pulse comments error: $e');
    }
    return [];
  }
}

final pulseRepositoryProvider = Provider<PulseRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return PulseRepository(apiClient);
});
