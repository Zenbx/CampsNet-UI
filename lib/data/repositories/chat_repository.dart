import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/message.dart';

class ChatRepository {
  final ApiClient _apiClient;

  ChatRepository(this._apiClient);

  Future<List<Conversation>> getConversations() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.conversations);
      if (response.data['success']) {
        return (response.data['data'] as List)
            .map((c) => Conversation.fromJson(c))
            .toList();
      }
    } catch (e) {
      print('Get conversations error: $e');
    }
    return [];
  }

  Future<Conversation?> createConversation({
    required String participantId,
    bool isGroup = false,
    String? name,
    List<String>? participantIds,
  }) async {
    try {
      final data = {
        'isGroup': isGroup,
        if (!isGroup) 'participantId': participantId,
        if (isGroup) 'name': name,
        if (isGroup) 'participantIds': participantIds,
      };

      final response =
          await _apiClient.post(ApiEndpoints.conversations, data: data);
      if (response.data['success']) {
        return Conversation.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Create conversation error: $e');
    }
    return null;
  }

  Future<Map<String, dynamic>> getMessages(String conversationId,
      {int page = 1, int limit = 50}) async {
    try {
      final response = await _apiClient
          .get(ApiEndpoints.messages(conversationId), queryParameters: {
        'page': page,
        'limit': limit,
      });
      if (response.data['success']) {
        final data = response.data['data'];
        final List<Message> messages =
            (data['messages'] as List).map((m) => Message.fromJson(m)).toList();
        return {
          'messages': messages,
          'pagination': data['pagination'],
        };
      }
    } catch (e) {
      print('Get messages error: $e');
    }
    return {'messages': [], 'pagination': {}};
  }

  Future<Message?> sendMessage(
    String conversationId, {
    String? content,
    String type = 'text',
    dynamic media,
  }) async {
    try {
      final path = ApiEndpoints.messages(conversationId);
      Response response;

      if (type == 'text') {
        response = await _apiClient.post(path, data: {
          'content': content,
          'type': type,
        });
      } else {
        response = await _apiClient.postMultipart(path, data: {
          if (content != null) 'content': content,
          'type': type,
          'media': media,
        });
      }

      if (response.data['success']) {
        return Message.fromJson(response.data['data']);
      }
    } catch (e) {
      print('Send message error: $e');
    }
    return null;
  }

  Future<bool> markAsRead(String conversationId) async {
    try {
      final response =
          await _apiClient.put(ApiEndpoints.markAsRead(conversationId));
      return response.data['success'];
    } catch (e) {
      print('Mark as read error: $e');
      return false;
    }
  }
}

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return ChatRepository(apiClient);
});
