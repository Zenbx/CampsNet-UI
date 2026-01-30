class ApiEndpoints {
  // Change state to the local IP address of your server
  static const String baseUrl = 'http://192.168.1.10:8000/api/v1';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';

  // Users
  static const String profile = '/users/me';
  static const String userSearch = '/users/search';
  static String userProfile(String id) => '/users/$id';

  // Pulse
  static const String pulse = '/pulse';
  static String pulseLike(String id) => '/pulse/$id/like';
  static String pulseComments(String id) => '/pulse/$id/comments';

  // Communities
  static const String communities = '/communities';
  static String communityJoin(String id) => '/communities/$id/join';
  static String communityLeave(String id) => '/communities/$id/members/me';
  static String communityPosts(String id) => '/communities/$id/posts';

  // Events
  static const String events = '/events';
  static String eventRegister(String id) => '/events/$id/register';

  // Messaging
  static const String conversations = '/conversations';
  static String messages(String id) => '/conversations/$id/messages';
  static String markAsRead(String id) => '/conversations/$id/read';

  // Notifications
  static const String notifications = '/notifications';
  static String markNotificationRead(String id) => '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';

  // Announcements
  static const String announcements = '/announcements';

  // Calls
  static const String initiateCall = '/calls/initiate';
  static String acceptCall(String id) => '/calls/$id/accept';
  static String rejectCall(String id) => '/calls/$id/reject';
  static String endCall(String id) => '/calls/$id/end';
}
