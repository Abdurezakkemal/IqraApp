import '../models/notification_model.dart';
import '../../domain/entities/notification.dart';

abstract class NotificationLocalDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(String notificationId);
  Future<void> clearAllNotifications();
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  // Mock data based on the UI you provided
  static List<NotificationModel> _notifications = [
    NotificationModel(
      id: '1',
      title: 'You will be tested!',
      message: 'NO Exception\nMufti Menk\nYouTube',
      type: NotificationType.general,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      isRead: false,
      imageUrl: 'assets/images/mufti_menk.jpg',
    ),
    NotificationModel(
      id: '2',
      title: 'Don\'t miss Salah !!',
      message:
          'Its time for zuhr and dont miss the reward for praying zuhr benefits of praying zuhr prayer continue reading...',
      type: NotificationType.prayer,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    NotificationModel(
      id: '3',
      title: 'Today\'s task',
      message: 'Get the huge reward in Jannah for reciting this surah.',
      type: NotificationType.quran,
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      isRead: false,
    ),
    NotificationModel(
      id: '4',
      title: 'Morning Dhikr Reminder',
      message:
          'Start your day with remembrance of Allah. Recite morning adhkar for protection and blessings.',
      type: NotificationType.reminder,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    NotificationModel(
      id: '5',
      title: 'Quran Reading Goal',
      message:
          'You\'re doing great! You\'ve completed 3 pages today. Keep up the good work.',
      type: NotificationType.quran,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
    ),
  ];

  @override
  Future<List<NotificationModel>> getNotifications() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_notifications);
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = NotificationModel.fromEntity(
        _notifications[index].copyWith(isRead: true),
      );
    }
  }

  @override
  Future<void> markAllAsRead() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _notifications = _notifications
        .map((n) => NotificationModel.fromEntity(n.copyWith(isRead: true)))
        .toList();
  }

  @override
  Future<void> deleteNotification(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _notifications.removeWhere((n) => n.id == notificationId);
  }

  @override
  Future<void> clearAllNotifications() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _notifications.clear();
  }
}
