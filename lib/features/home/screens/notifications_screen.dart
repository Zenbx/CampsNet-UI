import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mocks/mock_data.dart';

enum NotificationType {
  like,
  comment,
  follow,
  mention,
  community,
  event,
  announcement,
}

class NotificationItem {
  final String id;
  final NotificationType type;
  final String userId;
  final String? userAvatarUrl;
  final String userName;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  final bool isRead;
  final String? actionUrl;

  NotificationItem({
    required this.id,
    required this.type,
    required this.userId,
    this.userAvatarUrl,
    required this.userName,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    this.isRead = false,
    this.actionUrl,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return '${(difference.inDays / 7).floor()}sem';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}j';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'maintenant';
    }
  }

  List<NotificationItem> get _mockNotifications {
    final now = DateTime.now();
    return [
      NotificationItem(
        id: '1',
        type: NotificationType.like,
        userId: '1',
        userName: MockData.users[0].fullName,
        userAvatarUrl: MockData.users[0].avatarUrl,
        content: 'a aimé votre publication',
        imageUrl: 'https://picsum.photos/seed/notif1/400/400',
        timestamp: now.subtract(const Duration(minutes: 5)),
      ),
      NotificationItem(
        id: '2',
        type: NotificationType.comment,
        userId: '2',
        userName: MockData.users[1].fullName,
        userAvatarUrl: MockData.users[1].avatarUrl,
        content: 'a commenté: "C\'est génial! 🔥"',
        imageUrl: 'https://picsum.photos/seed/notif2/400/400',
        timestamp: now.subtract(const Duration(minutes: 15)),
        isRead: true,
      ),
      NotificationItem(
        id: '3',
        type: NotificationType.follow,
        userId: '3',
        userName: MockData.users[2].fullName,
        userAvatarUrl: MockData.users[2].avatarUrl,
        content: 'a commencé à vous suivre',
        timestamp: now.subtract(const Duration(hours: 1)),
      ),
      NotificationItem(
        id: '4',
        type: NotificationType.mention,
        userId: '4',
        userName: MockData.users[3].fullName,
        userAvatarUrl: MockData.users[3].avatarUrl,
        content: 'vous a mentionné dans un commentaire',
        timestamp: now.subtract(const Duration(hours: 2)),
      ),
      NotificationItem(
        id: '5',
        type: NotificationType.community,
        userId: '5',
        userName: 'Club GI',
        content: 'a publié une nouvelle annonce',
        timestamp: now.subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      NotificationItem(
        id: '6',
        type: NotificationType.event,
        userId: '6',
        userName: 'Soirée Intégration',
        content: 'commence dans 1 heure',
        timestamp: now.subtract(const Duration(hours: 23)),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark
                      ? AppColors.amberSignature.withValues(alpha: 0.1)
                      : AppColors.amberDark.withValues(alpha: 0.1),
                ),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor:
                  isDark ? AppColors.amberSignature : AppColors.amberDark,
              labelColor:
                  isDark ? AppColors.amberSignature : AppColors.amberDark,
              unselectedLabelColor: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              labelStyle: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              tabs: const [
                Tab(text: 'Toutes'),
                Tab(text: 'Non lues'),
                Tab(text: 'Mentions'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationsList(_mockNotifications),
          _buildNotificationsList(
              _mockNotifications.where((n) => !n.isRead).toList()),
          _buildNotificationsList(_mockNotifications
              .where((n) => n.type == NotificationType.mention)
              .toList()),
        ],
      ),
    );
  }

  Widget _buildNotificationsList(List<NotificationItem> notifications) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.bell,
              size: 64,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.textDisabledDark
                  : AppColors.textDisabledLight,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Aucune notification',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return _NotificationCard(
          notification: notifications[index],
          timeAgo: _getTimeAgo(notifications[index].timestamp),
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem notification;
  final String timeAgo;

  const _NotificationCard({
    required this.notification,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: notification.isRead
          ? Colors.transparent
          : (isDark
              ? AppColors.amberSignature.withValues(alpha: 0.05)
              : AppColors.amberDark.withValues(alpha: 0.03)),
      child: InkWell(
        onTap: () {
          if (notification.actionUrl != null) {
            context.push(notification.actionUrl!);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? AppColors.amberSignature.withValues(alpha: 0.05)
                    : AppColors.amberDark.withValues(alpha: 0.05),
              ),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar with type indicator
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: notification.userAvatarUrl == null
                          ? LinearGradient(
                              colors: [
                                AppColors.amberSignature
                                    .withValues(alpha: 0.6),
                                AppColors.secondaryDark.withValues(alpha: 0.6),
                              ],
                            )
                          : null,
                      image: notification.userAvatarUrl != null
                          ? DecorationImage(
                              image: NetworkImage(notification.userAvatarUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: notification.userAvatarUrl == null
                        ? const Icon(
                            LucideIcons.user,
                            color: Colors.white,
                            size: 24,
                          )
                        : null,
                  ),
                  // Type badge
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: _getTypeColor(notification.type),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        _getTypeIcon(notification.type),
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          TextSpan(
                            text: notification.userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: ' ${notification.content}',
                          ),
                        ],
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      timeAgo,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),

              // Thumbnail or action button
              const SizedBox(width: AppSpacing.sm),
              if (notification.imageUrl != null)
                ClipRRect(
                  borderRadius: AppRadius.radiusSM,
                  child: Image.network(
                    notification.imageUrl!,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                )
              else if (notification.type == NotificationType.follow)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.amberSignature, AppColors.amberDark],
                    ),
                    borderRadius: AppRadius.radiusSM,
                  ),
                  child: const Text(
                    'Suivre',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),

              // Unread indicator
              if (!notification.isRead)
                Container(
                  margin: const EdgeInsets.only(left: AppSpacing.sm),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.amberSignature
                        : AppColors.amberDark,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return Colors.red;
      case NotificationType.comment:
        return Colors.blue;
      case NotificationType.follow:
        return AppColors.success;
      case NotificationType.mention:
        return Colors.purple;
      case NotificationType.community:
        return AppColors.amberSignature;
      case NotificationType.event:
        return Colors.orange;
      case NotificationType.announcement:
        return AppColors.info;
    }
  }

  IconData _getTypeIcon(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return LucideIcons.heart;
      case NotificationType.comment:
        return LucideIcons.messageCircle;
      case NotificationType.follow:
        return LucideIcons.userPlus;
      case NotificationType.mention:
        return LucideIcons.atSign;
      case NotificationType.community:
        return LucideIcons.users;
      case NotificationType.event:
        return LucideIcons.calendar;
      case NotificationType.announcement:
        return LucideIcons.megaphone;
    }
  }
}
