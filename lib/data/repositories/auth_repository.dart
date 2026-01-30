import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/services/storage_service.dart';
import '../models/user.dart';
import 'dart:convert';

class AuthRepository {
  final ApiClient _apiClient;
  final StorageService _storageService;

  AuthRepository(this._apiClient, this._storageService);

  Future<User?> login(String pseudo, String password) async {
    try {
      final response = await _apiClient.post(ApiEndpoints.login, data: {
        'pseudo': pseudo,
        'password': password,
      });

      if (response.data['success']) {
        final data = response.data['data'];
        final token = data['token'];
        final user = User.fromJson(data['user']);

        await _storageService.saveToken(token);
        await _storageService.saveUser(jsonEncode(user.toJson()));

        return user;
      }
    } catch (e) {
      print('Login error: $e');
    }
    return null;
  }

  Future<User?> register({
    required String firstName,
    required String lastName,
    required String pseudo,
    required String password,
    required String role,
  }) async {
    try {
      final response = await _apiClient.post(ApiEndpoints.register, data: {
        'firstName': firstName,
        'lastName': lastName,
        'pseudo': pseudo,
        'password': password,
        'role': role,
      });

      if (response.data['success']) {
        final data = response.data['data'];
        final token = data['token'];
        final user = User.fromJson(data['user']);

        await _storageService.saveToken(token);
        await _storageService.saveUser(jsonEncode(user.toJson()));

        return user;
      }
    } catch (e) {
      print('Register error: $e');
    }
    return null;
  }

  Future<void> logout() async {
    await _storageService.removeToken();
    await _storageService.clearAll();
  }

  bool isLoggedIn() {
    return _storageService.getToken() != null;
  }

  User? getCurrentUser() {
    final userJson = _storageService.getUser();
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  final storageService = ref.watch(storageServiceProvider);
  return AuthRepository(apiClient, storageService);
});
