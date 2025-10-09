import 'package:itjobhub/models/notification_model.dart';

/// Notification Service
/// 
/// Manages app notifications with mock data
/// TODO: Replace with actual API integration and push notifications
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  // Mock data storage
  final List<NotificationModel> _notifications = [];
  
  // Current user role
  String _userRole = 'candidate'; // 'candidate' or 'employer'

  /// Initialize service with user role
  void initialize({required String userRole}) {
    _userRole = userRole;
    _loadMockData();
  }

  /// Get all notifications
  List<NotificationModel> getAllNotifications() {
    return List.from(_notifications)
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get unread notifications
  List<NotificationModel> getUnreadNotifications() {
    return _notifications.where((n) => !n.isRead).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get notifications by type
  List<NotificationModel> getNotificationsByType(NotificationType type) {
    return _notifications.where((n) => n.type == type).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get total unread count
  int getUnreadCount() {
    return _notifications.where((n) => !n.isRead).length;
  }

  /// Mark notification as read
  Future<void> markAsRead(String notificationId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  /// Mark all notifications as read
  Future<void> markAllAsRead() async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));

    for (int i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
  }

  /// Delete notification
  Future<void> deleteNotification(String notificationId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 200));

    _notifications.removeWhere((n) => n.id == notificationId);
  }

  /// Clear all notifications
  Future<void> clearAllNotifications() async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));

    _notifications.clear();
  }

  /// Add a new notification (for testing/mock)
  void addNotification(NotificationModel notification) {
    _notifications.insert(0, notification);
  }

  /// Get grouped notifications (by date)
  List<NotificationGroup> getGroupedNotifications() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    
    final todayNotifications = <NotificationModel>[];
    final yesterdayNotifications = <NotificationModel>[];
    final olderNotifications = <NotificationModel>[];

    for (final notification in getAllNotifications()) {
      final notificationDate = DateTime(
        notification.timestamp.year,
        notification.timestamp.month,
        notification.timestamp.day,
      );

      if (notificationDate == today) {
        todayNotifications.add(notification);
      } else if (notificationDate == yesterday) {
        yesterdayNotifications.add(notification);
      } else {
        olderNotifications.add(notification);
      }
    }

    final groups = <NotificationGroup>[];
    
    if (todayNotifications.isNotEmpty) {
      groups.add(NotificationGroup(
        label: 'Today',
        notifications: todayNotifications,
      ));
    }
    
    if (yesterdayNotifications.isNotEmpty) {
      groups.add(NotificationGroup(
        label: 'Yesterday',
        notifications: yesterdayNotifications,
      ));
    }
    
    if (olderNotifications.isNotEmpty) {
      groups.add(NotificationGroup(
        label: 'Earlier',
        notifications: olderNotifications,
      ));
    }

    return groups;
  }

  /// Load mock data for testing
  void _loadMockData() {
    _notifications.clear();

    if (_userRole == 'candidate') {
      _loadMockCandidateNotifications();
    } else {
      _loadMockEmployerNotifications();
    }
  }

  void _loadMockCandidateNotifications() {
    final now = DateTime.now();

    _notifications.addAll([
      // New message notification (unread)
      NotificationModel(
        id: 'notif_1',
        title: 'New message from TechCorp',
        message: 'Sarah Johnson sent you a message about the Senior Flutter Developer position',
        type: NotificationType.message,
        timestamp: now.subtract(const Duration(minutes: 15)),
        isRead: false,
        data: {
          'conversationId': 'conv_1',
          'jobTitle': 'Senior Flutter Developer',
        },
      ),

      // Interview reminder (unread)
      NotificationModel(
        id: 'notif_2',
        title: 'Interview Tomorrow',
        message: 'Your video interview with TechCorp is scheduled for tomorrow at 10:00 AM',
        type: NotificationType.interview,
        timestamp: now.subtract(const Duration(hours: 2)),
        isRead: false,
        data: {
          'interviewId': 'int_1',
          'interviewType': 'video',
          'scheduledTime': '2025-10-09T10:00:00',
        },
      ),

      // Application status update (unread)
      NotificationModel(
        id: 'notif_3',
        title: 'Application Update',
        message: 'Your application for Mobile App Developer at StartupHub is now under review',
        type: NotificationType.application,
        timestamp: now.subtract(const Duration(hours: 5)),
        isRead: false,
        data: {
          'applicationId': 'app_2',
          'status': 'reviewing',
        },
      ),

      // New job match (read)
      NotificationModel(
        id: 'notif_4',
        title: 'New Job Match',
        message: '3 new jobs match your profile: Flutter Developer, React Native Developer, and more',
        type: NotificationType.jobMatch,
        timestamp: now.subtract(const Duration(hours: 8)),
        isRead: true,
        data: {
          'matchCount': 3,
        },
      ),

      // Profile view (read)
      NotificationModel(
        id: 'notif_5',
        title: 'Profile Viewed',
        message: 'InnovateLabs viewed your profile',
        type: NotificationType.profileView,
        timestamp: now.subtract(const Duration(days: 1)),
        isRead: true,
        data: {
          'companyName': 'InnovateLabs',
          'companyId': 'comp_3',
        },
      ),

      // Interview scheduled (read)
      NotificationModel(
        id: 'notif_6',
        title: 'Interview Scheduled',
        message: 'TechCorp has scheduled an interview with you for the Senior Flutter Developer position',
        type: NotificationType.interview,
        timestamp: now.subtract(const Duration(days: 1, hours: 3)),
        isRead: true,
        data: {
          'interviewId': 'int_1',
          'jobTitle': 'Senior Flutter Developer',
        },
      ),

      // Application accepted (read)
      NotificationModel(
        id: 'notif_7',
        title: 'Application Accepted',
        message: 'Congratulations! Your application for Flutter Engineer at InnovateLabs has been accepted',
        type: NotificationType.application,
        timestamp: now.subtract(const Duration(days: 2)),
        isRead: true,
        data: {
          'applicationId': 'app_3',
          'status': 'approved',
        },
      ),

      // CV parsed notification (read)
      NotificationModel(
        id: 'notif_8',
        title: 'CV Parsed Successfully',
        message: 'Your CV has been parsed and your profile has been updated with new information',
        type: NotificationType.cvParsed,
        timestamp: now.subtract(const Duration(days: 3)),
        isRead: true,
        data: {
          'skillsAdded': 5,
          'experiencesAdded': 2,
        },
      ),

      // System notification (read)
      NotificationModel(
        id: 'notif_9',
        title: 'Welcome to IT Job Finder',
        message: 'Complete your profile to get better job recommendations',
        type: NotificationType.system,
        timestamp: now.subtract(const Duration(days: 5)),
        isRead: true,
        data: {
          'action': 'complete_profile',
        },
      ),
    ]);
  }

  void _loadMockEmployerNotifications() {
    final now = DateTime.now();

    _notifications.addAll([
      // New application (unread)
      NotificationModel(
        id: 'notif_1',
        title: 'New Application Received',
        message: 'John Doe applied for the Senior Flutter Developer position',
        type: NotificationType.application,
        timestamp: now.subtract(const Duration(hours: 1)),
        isRead: false,
        data: {
          'applicationId': 'app_1',
          'candidateName': 'John Doe',
          'jobTitle': 'Senior Flutter Developer',
        },
      ),

      // Message notification (unread)
      NotificationModel(
        id: 'notif_2',
        title: 'New message from candidate',
        message: 'John Doe sent you a message',
        type: NotificationType.message,
        timestamp: now.subtract(const Duration(hours: 3)),
        isRead: false,
        data: {
          'conversationId': 'conv_1',
          'candidateName': 'John Doe',
        },
      ),

      // Interview confirmed (read)
      NotificationModel(
        id: 'notif_3',
        title: 'Interview Confirmed',
        message: 'John Doe confirmed the interview for tomorrow at 10:00 AM',
        type: NotificationType.interview,
        timestamp: now.subtract(const Duration(days: 1)),
        isRead: true,
        data: {
          'interviewId': 'int_1',
          'candidateName': 'John Doe',
        },
      ),

      // Multiple applications (read)
      NotificationModel(
        id: 'notif_4',
        title: '5 New Applications',
        message: 'Your Mobile App Developer job posting received 5 new applications',
        type: NotificationType.application,
        timestamp: now.subtract(const Duration(days: 2)),
        isRead: true,
        data: {
          'jobId': 'job_2',
          'applicationCount': 5,
        },
      ),

      // System notification (read)
      NotificationModel(
        id: 'notif_5',
        title: 'Job Posting Expires Soon',
        message: 'Your "Flutter Developer" job posting will expire in 3 days',
        type: NotificationType.warning,
        timestamp: now.subtract(const Duration(days: 3)),
        isRead: true,
        data: {
          'jobId': 'job_1',
          'expiresIn': 3,
        },
      ),
    ]);
  }

  /// Clear all data (for testing/logout)
  void clear() {
    _notifications.clear();
  }
}
