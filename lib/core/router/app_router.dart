import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/screens/create_post_screen.dart';
import '../../features/home/screens/post_detail_screen.dart';
import '../../features/home/screens/notifications_screen.dart';
import '../../features/communities/screens/communities_screen.dart';
import '../../features/messages/screens/messages_screen.dart';
import '../../features/messages/screens/chat_screen.dart';
import '../../features/messages/screens/new_conversation_screen.dart';
import '../../features/events/screens/events_screen.dart';
import '../../features/events/screens/event_detail_screen.dart';
import '../../features/events/screens/create_event_screen.dart';
import '../../features/events/screens/edit_event_screen.dart';
import '../../features/events/screens/invite_event_screen.dart';
import '../../features/events/screens/event_history_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/communities/screens/community_detail_screen.dart';
import '../../features/communities/screens/create_community_screen.dart';
import '../../features/communities/screens/edit_community_screen.dart';
import '../../features/communities/screens/manage_members_screen.dart';
import '../../features/communities/screens/add_member_screen.dart';
import '../../features/communities/screens/community_settings_screen.dart';
import '../../features/communities/screens/create_subcommunity_screen.dart';
import '../../features/messages/screens/create_group_screen.dart';
import '../../features/messages/screens/group_chat_screen.dart';
import '../../features/profile/screens/user_profile_screen.dart';
import '../../features/calls/call_audio_incoming.dart';
import '../../features/calls/call_audio_active.dart';
import '../../features/calls/call_video_incoming.dart';
import '../../features/calls/call_video_active.dart';
import '../../features/social/screens/social_feed_screen.dart';
import '../../features/social/screens/create_social_post_screen.dart';
import '../../features/home/screens/create_announcement_screen.dart';
import '../../features/ai/screens/ai_assistant_screen.dart';
import '../layout/main_layout.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      // Standalone routes (no bottom nav bar)
      GoRoute(
        path: '/call/audio/incoming/:name',
        name: 'call_audio_incoming',
        builder: (context, state) => CallAudioIncoming(
            name: Uri.decodeComponent(state.pathParameters['name']!)),
      ),
      GoRoute(
        path: '/call/audio/active/:name',
        name: 'call_audio_active',
        builder: (context, state) => CallAudioActive(
            name: Uri.decodeComponent(state.pathParameters['name']!)),
      ),
      GoRoute(
        path: '/call/video/incoming/:name',
        name: 'call_video_incoming',
        builder: (context, state) => CallVideoIncoming(
            name: Uri.decodeComponent(state.pathParameters['name']!)),
      ),
      GoRoute(
        path: '/call/video/active/:name',
        name: 'call_video_active',
        builder: (context, state) => CallVideoActive(
            name: Uri.decodeComponent(state.pathParameters['name']!)),
      ),
      GoRoute(
        path: '/chat/:id',
        name: 'chat',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ChatScreen(conversationId: id);
        },
      ),
      GoRoute(
        path: '/chat/create',
        name: 'create_group',
        builder: (context, state) => const CreateGroupScreen(),
      ),
      GoRoute(
        path: '/chat/group/:id',
        name: 'group_chat',
        builder: (context, state) =>
            GroupChatScreen(groupId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/home/create-post',
        name: 'create_post',
        builder: (context, state) => const CreatePostScreen(),
      ),
      GoRoute(
        path: '/messages/new',
        name: 'new_conversation',
        builder: (context, state) => const NewConversationScreen(),
      ),
      GoRoute(
        path: '/post/:id',
        name: 'post_detail',
        builder: (context, state) =>
            PostDetailScreen(postId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/communities/add-member',
        name: 'add_member',
        builder: (context, state) => const AddMemberScreen(),
      ),
      GoRoute(
        path: '/communities/:id/settings',
        name: 'community_settings',
        builder: (context, state) => const CommunitySettingsScreen(),
      ),
      // Social Feed moved to Bottom Nav as 'Pulse'
      GoRoute(
        path: '/social/create',
        name: 'create_social_post',
        builder: (context, state) => const CreateSocialPostScreen(),
      ),
      GoRoute(
        path: '/announcements/create',
        name: 'create_announcement',
        builder: (context, state) => const CreateAnnouncementScreen(),
      ),
      GoRoute(
        path: '/ai-assistant',
        name: 'ai_assistant',
        builder: (context, state) => const AIAssistantScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main App Routes with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const HomeScreen(),
            ),
          ),
          GoRoute(
            path: '/communities',
            name: 'communities',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const CommunitiesScreen(),
            ),
          ),
          GoRoute(
            path: '/messages',
            name: 'messages',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const MessagesScreen(),
            ),
          ),
          GoRoute(
            path: '/pulse',
            name: 'pulse',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const SocialFeedScreen(),
            ),
          ),
          GoRoute(
            path: '/events',
            name: 'events',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const EventsScreen(),
            ),
          ),
          GoRoute(
            path: '/events/create',
            name: 'create_event',
            builder: (context, state) => const CreateEventScreen(),
          ),
          GoRoute(
            path: '/events/:id',
            name: 'event_detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return EventDetailScreen(eventId: id);
            },
          ),
          GoRoute(
            path: '/events/:id/edit',
            name: 'edit_event',
            builder: (context, state) =>
                EditEventScreen(eventId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/events/:id/invite',
            name: 'invite_event',
            builder: (context, state) =>
                InviteEventScreen(eventId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/events/history',
            name: 'event_history',
            builder: (context, state) => const EventHistoryScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context: context,
              state: state,
              child: const ProfileScreen(),
            ),
          ),
          GoRoute(
            path: '/profile/edit',
            name: 'edit_profile',
            builder: (context, state) => const EditProfileScreen(),
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/users/:id',
            name: 'user_profile',
            builder: (context, state) =>
                UserProfileScreen(userId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/communities/create',
            name: 'create_community',
            builder: (context, state) => const CreateCommunityScreen(),
          ),
          GoRoute(
            path: '/communities/create-sub/:parentId',
            name: 'create_subcommunity',
            builder: (context, state) => CreateSubcommunityScreen(
              parentCommunityId: state.pathParameters['parentId']!,
            ),
          ),
          GoRoute(
            path: '/communities/:id',
            name: 'community_detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return CommunityDetailScreen(communityId: id);
            },
          ),
          GoRoute(
            path: '/communities/:id/edit',
            name: 'edit_community',
            builder: (context, state) =>
                EditCommunityScreen(communityId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/communities/:id/manage',
            name: 'manage_members',
            builder: (context, state) => const ManageMembersScreen(),
          ),
        ],
      ),
    ],
  );
});

CustomTransitionPage _buildPageWithTransition({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
          opacity: animation,
          child: child); // Simple fade for main tabs is standard compliant
    },
  );
}
