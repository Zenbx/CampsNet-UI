import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/user.dart';

class UserRepository {
  final ApiClient _apiClient;

  UserRepository(this._apiClient);

  Future<User?> getMe() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.profile);
      if (response.data['success']) {
        return User.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Get profile error: $e');
    }
    return null;
  }

  Future<User?> getUserProfile(String userId) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.userProfile(userId));
      if (response.data['success']) {
        return User.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Get user profile error: $e');
    }
    return null;
  }

  Future<List<User>> searchUsers(String query) async {
    try {
      final response = await _apiClient
          .get(ApiEndpoints.userSearch, queryParameters: {'q': query});
      if (response.data['success']) {
        return (response.data['data'] as List)
            .map((u) => User.fromJson(u))
            .toList();
      }
    } catch (e) {
      print('Search users error: $e');
    }
    return [];
  }

  Future<User?> updateProfile({
    String? firstName,
    String? lastName,
    String? bio,
    dynamic avatar,
    dynamic coverImage,
  }) async {
    try {
      final Map<String, dynamic> data = {};
      if (firstName != null) data['firstName'] = firstName;
      if (lastName != null) data['lastName'] = lastName;
      if (bio != null) data['bio'] = bio;
      if (avatar != null) data['avatar'] = avatar;
      if (coverImage != null) data['coverImage'] = coverImage;

      final response =
          await _apiClient.postMultipart(ApiEndpoints.profile, data: data);
      if (response.data['success']) {
        return User.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Update profile error: $e');
    }
    return null;
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return UserRepository(apiClient);
});
