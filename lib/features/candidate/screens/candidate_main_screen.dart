import 'package:flutter/material.dart';
import 'package:itjobhub/features/candidate/screens/job_board_screen.dart';
import 'package:itjobhub/features/candidate/screens/applications_screen.dart';
import 'package:itjobhub/features/candidate/screens/interview_list_screen.dart';
import 'package:itjobhub/features/candidate/screens/candidate_profile_screen.dart';
import 'package:itjobhub/features/shared/screens/conversations_screen.dart';
import 'package:itjobhub/features/shared/screens/notifications_screen.dart';
import 'package:itjobhub/services/message_service.dart';
import 'package:itjobhub/services/notification_service.dart';
import 'package:itjobhub/services/review_service.dart';

class CandidateMainScreen extends StatefulWidget {
  const CandidateMainScreen({super.key});

  @override
  State<CandidateMainScreen> createState() => _CandidateMainScreenState();
}

class _CandidateMainScreenState extends State<CandidateMainScreen> {
  final MessageService _messageService = MessageService();
  final NotificationService _notificationService = NotificationService();
  final ReviewService _reviewService = ReviewService();
  int _currentIndex = 0;
  int _unreadMessageCount = 0;
  int _unreadNotificationCount = 0;

  @override
  void initState() {
    super.initState();
    // Initialize services for candidate
    _messageService.initialize(
      userId: 'user_1',
      userName: 'John Doe',
      userRole: 'candidate',
    );
    _notificationService.initialize(userRole: 'candidate');
    _reviewService.initialize();
    _updateUnreadCounts();
  }

  void _updateUnreadCounts() {
    setState(() {
      _unreadMessageCount = _messageService.getTotalUnreadCount();
      _unreadNotificationCount = _notificationService.getUnreadCount();
    });
  }

  final List<Widget> _screens = const [
    JobBoardScreen(),
    ApplicationsScreen(),
    InterviewListScreen(),
    ConversationsScreen(),
    CandidateProfileScreen(),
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
          // Update unread counts when navigating to messages tab
          if (index == 3) {
            _updateUnreadCounts();
          }
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            activeIcon: Icon(Icons.work),
            label: 'Find Jobs',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Applications',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.event_outlined),
            activeIcon: Icon(Icons.event),
            label: 'Interviews',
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
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
