import 'package:flutter/material.dart';
import 'package:itjobhub/features/employer/screens/employer_jobs_screen.dart';
import 'package:itjobhub/features/employer/screens/employer_applications_screen.dart';
import 'package:itjobhub/features/employer/screens/employer_profile_screen.dart';
import 'package:itjobhub/features/shared/screens/conversations_screen.dart';
import 'package:itjobhub/services/message_service.dart';
import 'package:itjobhub/services/notification_service.dart';
import 'package:itjobhub/services/review_service.dart';

class EmployerMainScreen extends StatefulWidget {
  const EmployerMainScreen({super.key});

  @override
  State<EmployerMainScreen> createState() => _EmployerMainScreenState();
}

class _EmployerMainScreenState extends State<EmployerMainScreen> {
  final MessageService _messageService = MessageService();
  final NotificationService _notificationService = NotificationService();
  final ReviewService _reviewService = ReviewService();
  int _currentIndex = 0;
  int _unreadMessageCount = 0;

  @override
  void initState() {
    super.initState();
    // Initialize services for employer
    _messageService.initialize(
      userId: 'emp_user_1',
      userName: 'Company HR',
      userRole: 'employer',
    );
    _notificationService.initialize(userRole: 'employer');
    _reviewService.initialize();
    _updateUnreadCount();
  }

  void _updateUnreadCount() {
    setState(() {
      _unreadMessageCount = _messageService.getTotalUnreadCount();
    });
  }

  final List<Widget> _screens = const [
    EmployerJobsScreen(),
    EmployerApplicationsScreen(),
    ConversationsScreen(),
    EmployerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          // Update unread count when navigating to messages tab
          if (index == 2) {
            _updateUnreadCount();
          }
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            activeIcon: Icon(Icons.work),
            label: 'Jobs',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Applications',
          ),
          BottomNavigationBarItem(
            icon: _unreadMessageCount > 0
                ? Badge(
                    label: Text('$_unreadMessageCount'),
                    child: const Icon(Icons.message_outlined),
                  )
                : const Icon(Icons.message_outlined),
            activeIcon: _unreadMessageCount > 0
                ? Badge(
                    label: Text('$_unreadMessageCount'),
                    child: const Icon(Icons.message),
                  )
                : const Icon(Icons.message),
            label: 'Messages',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.business_outlined),
            activeIcon: Icon(Icons.business),
            label: 'Company',
          ),
        ],
      ),
    );
  }
}
