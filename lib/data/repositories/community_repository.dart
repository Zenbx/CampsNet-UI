import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/community.dart';
import '../models/post.dart';

class CommunityRepository {
  final ApiClient _apiClient;

  CommunityRepository(this._apiClient);

  Future<List<Community>> getCommunities(
      {String? category, String? type}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (category != null) queryParams['category'] = category;
      if (type != null) queryParams['type'] = type;

      final response = await _apiClient.get(ApiEndpoints.communities,
          queryParameters: queryParams);
      if (response.data['success']) {
        return (response.data['data'] as List)
            .map((c) => Community.fromJson(c))
            .toList();
      }
    } catch (e) {
      print('Get communities error: $e');
    }
    return [];
  }

  Future<Community?> createCommunity({
    required String name,
    required String description,
    required String type,
    required String category,
    dynamic icon,
    dynamic coverImage,
    String? rules,
  }) async {
    try {
      final data = {
        'name': name,
        'description': description,
        'type': type,
        'category': category,
        if (icon != null) 'icon': icon,
        if (coverImage != null) 'coverImage': coverImage,
        if (rules != null) 'rules': rules,
      };

      final response =
          await _apiClient.postMultipart(ApiEndpoints.communities, data: data);
      if (response.data['success']) {
        return Community.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Create community error: $e');
    }
    return null;
  }

  Future<bool> joinCommunity(String communityId) async {
    try {
      final response =
          await _apiClient.post(ApiEndpoints.communityJoin(communityId));
      return response.data['success'];
    } catch (e) {
      print('Join community error: $e');
      return false;
    }
  }

  Future<bool> leaveCommunity(String communityId) async {
    try {
      final response =
          await _apiClient.delete(ApiEndpoints.communityLeave(communityId));
      return response.data['success'];
    } catch (e) {
      print('Leave community error: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> getCommunityPosts(String communityId,
      {int page = 1, int limit = 20}) async {
    try {
      final response = await _apiClient
          .get(ApiEndpoints.communityPosts(communityId), queryParameters: {
        'page': page,
        'limit': limit,
      });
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
      print('Get community posts error: $e');
    }
    return {'posts': [], 'pagination': {}};
  }
}

final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return CommunityRepository(apiClient);
});
