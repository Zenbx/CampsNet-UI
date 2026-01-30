import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../network/api_client.dart';
import '../constants/api_endpoints.dart';

/// Service intended for Audio and Video calls inside the LAN.
class CallService {
  final ApiClient _apiClient;
  String? _currentCallId;

  CallService(this._apiClient);

  // Placeholder for initialization (e.g., WebRTC)
  Future<void> initialize() async {
    // Logic for LAN peer discovery or signaling
  }

  Future<void> startAudioCall(String userId) async {
    print('Initiating audio call to $userId');
    try {
      final response = await _apiClient.post(ApiEndpoints.initiateCall, data: {
        'receiverId': userId,
        'type': 'audio',
      });
      if (response.data['success']) {
        _currentCallId = response.data['data']['id'];
      }
    } catch (e) {
      print('Error starting audio call: $e');
    }
  }

  Future<void> startVideoCall(String userId) async {
    print('Initiating video call to $userId');
    try {
      final response = await _apiClient.post(ApiEndpoints.initiateCall, data: {
        'receiverId': userId,
        'type': 'video',
      });
      if (response.data['success']) {
        _currentCallId = response.data['data']['id'];
      }
    } catch (e) {
      print('Error starting video call: $e');
    }
  }

  Future<void> acceptCall(String callId) async {
    try {
      await _apiClient.put(ApiEndpoints.acceptCall(callId));
      _currentCallId = callId;
    } catch (e) {
      print('Error accepting call: $e');
    }
  }

  Future<void> rejectCall(String callId) async {
    try {
      await _apiClient.put(ApiEndpoints.rejectCall(callId));
      if (_currentCallId == callId) _currentCallId = null;
    } catch (e) {
      print('Error rejecting call: $e');
    }
  }

  Future<void> endCall() async {
    if (_currentCallId == null) return;
    try {
      await _apiClient.put(ApiEndpoints.endCall(_currentCallId!));
      print('Call ended: $_currentCallId');
      _currentCallId = null;
    } catch (e) {
      print('Error ending call: $e');
    }
  }
}

final callServiceProvider = Provider((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return CallService(apiClient);
});
