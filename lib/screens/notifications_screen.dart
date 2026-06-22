// lib/screens/notifications_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Notifications screen - push notifications and updates
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  String _selectedFilter = 'All';
  late AnimationController _animationController;

  final List<String> _filters = ['All', 'Order', 'Promo', 'Updates'];

  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: 'Order Delivered Successfully!',
      message: 'Your order #ORD-2024-001234 has been delivered. Enjoy your meal! 🍔',
      time: '2 min ago',
      type: NotificationType.order,
      isRead: false,
      icon: Icons.delivery_dining_rounded,
      color: AppColors.success,
    ),
    NotificationItem(
      id: '2',
      title: 'Special Offer: 50% Off',
      message: 'Get 50% off on your first order of the day. Use code: FIRST50',
      time: '1 hour ago',
      type: NotificationType.promo,
      isRead: false,
      icon: Icons.local_offer_rounded,
      color: AppColors.warning,
    ),
    NotificationItem(
      id: '3',
      title: 'New Restaurant Added!',
      message: 'Sushi World has joined BiteBox. Order now and get free delivery! 🍣',
      time: '3 hours ago',
      type: NotificationType.update,
      isRead: false,
      icon: Icons.restaurant_rounded,
      color: AppColors.info,
    ),
    NotificationItem(
      id: '4',
      title: 'Order Cancelled',
      message: 'Your order #ORD-2024-001230 has been cancelled due to payment issues.',
      time: '1 day ago',
      type: NotificationType.order,
      isRead: true,
      icon: Icons.cancel_rounded,
      color: AppColors.error,
    ),
    NotificationItem(
      id: '5',
      title: 'Loyalty Points Earned!',
      message: 'You earned 50 loyalty points from your recent order. Keep ordering! ⭐',
      time: '2 days ago',
      type: NotificationType.update,
      isRead: true,
      icon: Icons.star_rounded,
      color: AppColors.warning,
    ),
    NotificationItem(
      id: '6',
      title: 'Flash Sale: 30% Off Pizza',
      message: 'Order any pizza and get 30% off. Offer valid for the next 2 hours! 🍕',
      time: '3 days ago',
      type: NotificationType.promo,
      isRead: true,
      icon: Icons.local_pizza_rounded,
      color: AppColors.primary,
    ),
    NotificationItem(
      id: '7',
      title: 'Order Ready for Pickup',
      message: 'Your order #ORD-2024-001229 is ready for pickup at Burger House.',
      time: '4 days ago',
      type: NotificationType.order,
      isRead: true,
      icon: Icons.check_circle_rounded,
      color: AppColors.success,
    ),
    NotificationItem(
      id: '8',
      title: 'App Update Available',
      message: 'Version 2.0 is now available with new features and improvements.',
      time: '5 days ago',
      type: NotificationType.update,
      isRead: true,
      icon: Icons.system_update_rounded,
      color: AppColors.secondary,
    ),
  ];

  List<NotificationItem> get _filteredNotifications {
    if (_selectedFilter == 'All') {
      return _notifications;
    }
    return _notifications.where((notification) {
      switch (_selectedFilter) {
        case 'Order':
          return notification.type == NotificationType.order;
        case 'Promo':
          return notification.type == NotificationType.promo;
        case 'Updates':
          return notification.type == NotificationType.update;
        default:
          return true;
      }
    }).toList();
  }

  int get _unreadCount {
    return _notifications.where((n) => !n.isRead).length;
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification.isRead = true;
      }
    });
    _showSnackBar('All notifications marked as read');
  }

  void _markAsRead(String id) {
    setState(() {
      final notification = _notifications.firstWhere((n) => n.id == id);
      notification.isRead = true;
    });
  }

  void _deleteNotification(String id) {
    setState(() {
      _notifications.removeWhere((n) => n.id == id);
    });
    _showSnackBar('Notification deleted');
  }

  void _clearAllNotifications() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Clear All Notifications?',
          style: AppTextStyles.titleLarge,
        ),
        content: Text(
          'This will permanently delete all notifications. This action cannot be undone.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _notifications.clear();
              });
              Navigator.pop(context);
              _showSnackBar('All notifications cleared');
            },
            child: Text(
              'Clear All',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
            ),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filteredNotifications = _filteredNotifications;
    final unreadCount = _unreadCount;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
        appBar: AppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          foregroundColor: isDark ? AppColors.darkText : AppColors.onBackground,
          elevation: 0,
          title: Row(
            children: [
              Text(
                'Notifications',
                style: AppTextStyles.titleLarge.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (unreadCount > 0) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    unreadCount.toString(),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ],
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? AppColors.darkText : AppColors.onBackground,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            if (unreadCount > 0)
              IconButton(
                icon: Icon(
                  Icons.done_all_rounded,
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                ),
                onPressed: _markAllAsRead,
                tooltip: 'Mark all as read',
              ),
            IconButton(
              icon: Icon(
                Icons.delete_outline_rounded,
                color: isDark ? AppColors.darkText : AppColors.onBackground,
              ),
              onPressed: _notifications.isEmpty ? null : _clearAllNotifications,
              tooltip: 'Clear all',
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: Column(
            children: [
              // Filter Chips
              if (_notifications.isNotEmpty)
                _buildFilterChips(isDark),
              // Notifications List
              Expanded(
                child: filteredNotifications.isEmpty
                    ? _buildEmptyState(isDark)
                    : _buildNotificationsList(filteredNotifications, isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _filters.map((filter) {
            final isSelected = _selectedFilter == filter;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(
                  filter,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedFilter = filter;
                  });
                },
                backgroundColor: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                selectedColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primary
                      : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildNotificationsList(List<NotificationItem> notifications, bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return _buildNotificationCard(notification, isDark);
      },
    );
  }

  Widget _buildNotificationCard(NotificationItem notification, bool isDark) {
    return GestureDetector(
      onTap: () {
        if (!notification.isRead) {
          _markAsRead(notification.id);
        }
        // Handle notification tap based on type
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: notification.isRead
              ? (isDark ? AppColors.darkSurface : Colors.white)
              : (isDark ? AppColors.darkSurface2 : AppColors.primary.withValues(alpha: 0.05)),
          borderRadius: BorderRadius.circular(16),
          border: notification.isRead
              ? null
              : Border.all(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  width: 1.5,
                ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.overlay10,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: notification.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                notification.icon,
                color: notification.color,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: isDark ? AppColors.darkText : AppColors.onBackground,
                            fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.message,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        notification.time,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                        ),
                      ),
                      const Spacer(),
                      _buildTypeBadge(notification.type, isDark),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _deleteNotification(notification.id),
                        child: Icon(
                          Icons.close_rounded,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeBadge(NotificationType type, bool isDark) {
    final Map<NotificationType, (Color, String)> typeInfo = {
      NotificationType.order: (AppColors.success, 'Order'),
      NotificationType.promo: (AppColors.warning, 'Promo'),
      NotificationType.update: (AppColors.info, 'Update'),
    };

    final (color, label) = typeInfo[type]!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 9,
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_off_rounded,
              size: 60,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Notifications',
            style: AppTextStyles.headlineSmall.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _notifications.isEmpty
                ? 'You\'re all caught up!'
                : 'No notifications match your filter',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
            ),
          ),
          if (_notifications.isEmpty) ...[
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Browse Food',
                style: AppTextStyles.buttonLarge,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Enums and Models
enum NotificationType {
  order,
  promo,
  update,
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final NotificationType type;
  bool isRead;
  final IconData icon;
  final Color color;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
    required this.icon,
    required this.color,
  });
}