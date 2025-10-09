import 'package:itjobhub/models/message_model.dart';
import 'package:itjobhub/models/conversation_model.dart';
import 'package:itjobhub/widgets/common/chat_bubble.dart';

/// Message Service
/// 
/// Manages conversations and messages
/// TODO: Replace mock data with actual API integration
class MessageService {
  static final MessageService _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  // Mock data storage
  final List<Conversation> _conversations = [];
  final Map<String, List<Message>> _messagesByConversation = {};
  
  // Current user ID (mocked - would come from auth service)
  String _currentUserId = 'user_1';
  String _currentUserName = 'John Doe';
  String _currentUserRole = 'candidate'; // 'candidate' or 'employer'

  /// Initialize service with mock data
  void initialize({
    required String userId,
    required String userName,
    required String userRole,
  }) {
    _currentUserId = userId;
    _currentUserName = userName;
    _currentUserRole = userRole;
    _loadMockData();
  }

  /// Get all conversations for current user
  List<Conversation> getConversations() {
    return List.from(_conversations)
      ..sort((a, b) => b.lastActivity.compareTo(a.lastActivity));
  }

  /// Get messages for a specific conversation
  List<Message> getMessages(String conversationId) {
    return _messagesByConversation[conversationId] ?? [];
  }

  /// Get a specific conversation by ID
  Conversation? getConversation(String conversationId) {
    try {
      return _conversations.firstWhere((c) => c.id == conversationId);
    } catch (e) {
      return null;
    }
  }

  /// Get or create conversation with a specific user about a job
  Future<Conversation> getOrCreateConversation({
    required String participantId,
    required String participantName,
    required String participantRole,
    String? participantAvatarUrl,
    String? jobId,
    String? jobTitle,
  }) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));

    // Try to find existing conversation
    try {
      return _conversations.firstWhere(
        (c) => c.participantId == participantId && c.jobId == jobId,
      );
    } catch (e) {
      // Create new conversation
      final newConversation = Conversation(
        id: 'conv_${DateTime.now().millisecondsSinceEpoch}',
        participantId: participantId,
        participantName: participantName,
        participantAvatarUrl: participantAvatarUrl,
        participantRole: participantRole,
        jobId: jobId,
        jobTitle: jobTitle,
        lastActivity: DateTime.now(),
        unreadCount: 0,
      );

      _conversations.add(newConversation);
      _messagesByConversation[newConversation.id] = [];
      
      return newConversation;
    }
  }

  /// Send a message
  Future<Message> sendMessage({
    required String conversationId,
    required String text,
  }) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 500));

    final message = Message(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: _currentUserId,
      senderName: _currentUserName,
      text: text,
      timestamp: DateTime.now(),
      status: MessageStatus.sent,
      isRead: false,
    );

    // Add to messages list
    if (!_messagesByConversation.containsKey(conversationId)) {
      _messagesByConversation[conversationId] = [];
    }
    _messagesByConversation[conversationId]!.add(message);

    // Update conversation
    final conversationIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        lastMessage: message,
        lastActivity: DateTime.now(),
      );
    }

    return message;
  }

  /// Mark conversation as read
  Future<void> markConversationAsRead(String conversationId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 200));

    final conversationIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        unreadCount: 0,
      );
    }

    // Mark all messages as read
    final messages = _messagesByConversation[conversationId] ?? [];
    for (int i = 0; i < messages.length; i++) {
      if (messages[i].senderId != _currentUserId && !messages[i].isRead) {
        messages[i] = messages[i].copyWith(isRead: true);
      }
    }
  }

  /// Get total unread count across all conversations
  int getTotalUnreadCount() {
    return _conversations.fold(0, (sum, conv) => sum + conv.unreadCount);
  }

  /// Delete a conversation
  Future<void> deleteConversation(String conversationId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));

    _conversations.removeWhere((c) => c.id == conversationId);
    _messagesByConversation.remove(conversationId);
  }

  /// Search conversations
  List<Conversation> searchConversations(String query) {
    if (query.isEmpty) return getConversations();

    final lowerQuery = query.toLowerCase();
    return _conversations.where((conv) {
      return conv.participantName.toLowerCase().contains(lowerQuery) ||
          (conv.jobTitle?.toLowerCase().contains(lowerQuery) ?? false) ||
          (conv.lastMessage?.text.toLowerCase().contains(lowerQuery) ?? false);
    }).toList()
      ..sort((a, b) => b.lastActivity.compareTo(a.lastActivity));
  }

  /// Load mock data for testing
  void _loadMockData() {
    _conversations.clear();
    _messagesByConversation.clear();

    // Create mock conversations based on user role
    if (_currentUserRole == 'candidate') {
      _loadMockCandidateConversations();
    } else {
      _loadMockEmployerConversations();
    }
  }

  void _loadMockCandidateConversations() {
    final now = DateTime.now();

    // Conversation 1: With TechCorp Recruiter
    final conv1 = Conversation(
      id: 'conv_1',
      participantId: 'emp_1',
      participantName: 'Sarah Johnson',
      participantRole: 'employer',
      jobId: 'job_1',
      jobTitle: 'Senior Flutter Developer',
      lastActivity: now.subtract(const Duration(minutes: 15)),
      unreadCount: 2,
    );
    _conversations.add(conv1);

    _messagesByConversation[conv1.id] = [
      Message(
        id: 'msg_1',
        conversationId: conv1.id,
        senderId: 'emp_1',
        senderName: 'Sarah Johnson',
        text: 'Hi! I reviewed your application for the Senior Flutter Developer position.',
        timestamp: now.subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
        isRead: true,
      ),
      Message(
        id: 'msg_2',
        conversationId: conv1.id,
        senderId: _currentUserId,
        senderName: _currentUserName,
        text: 'Thank you! I\'m very excited about this opportunity.',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 45)),
        status: MessageStatus.read,
        isRead: false,
      ),
      Message(
        id: 'msg_3',
        conversationId: conv1.id,
        senderId: 'emp_1',
        senderName: 'Sarah Johnson',
        text: 'Great! We\'d like to schedule an interview with you. Are you available this week?',
        timestamp: now.subtract(const Duration(minutes: 15)),
        status: MessageStatus.sent,
        isRead: false,
      ),
      Message(
        id: 'msg_4',
        conversationId: conv1.id,
        senderId: 'emp_1',
        senderName: 'Sarah Johnson',
        text: 'We have slots available on Thursday at 2 PM or Friday at 10 AM.',
        timestamp: now.subtract(const Duration(minutes: 15)),
        status: MessageStatus.sent,
        isRead: false,
      ),
    ];

    // Update conversation with last message
    final lastMsg1 = _messagesByConversation[conv1.id]!.last;
    _conversations[0] = conv1.copyWith(lastMessage: lastMsg1);

    // Conversation 2: With StartupHub
    final conv2 = Conversation(
      id: 'conv_2',
      participantId: 'emp_2',
      participantName: 'Michael Chen',
      participantRole: 'employer',
      jobId: 'job_2',
      jobTitle: 'Mobile App Developer',
      lastActivity: now.subtract(const Duration(days: 1)),
      unreadCount: 0,
    );
    _conversations.add(conv2);

    _messagesByConversation[conv2.id] = [
      Message(
        id: 'msg_5',
        conversationId: conv2.id,
        senderId: _currentUserId,
        senderName: _currentUserName,
        text: 'Hello, I\'m interested in the Mobile App Developer position.',
        timestamp: now.subtract(const Duration(days: 2)),
        status: MessageStatus.read,
        isRead: false,
      ),
      Message(
        id: 'msg_6',
        conversationId: conv2.id,
        senderId: 'emp_2',
        senderName: 'Michael Chen',
        text: 'Hi! Thanks for reaching out. Can you tell me about your experience with React Native?',
        timestamp: now.subtract(const Duration(days: 1, hours: 12)),
        status: MessageStatus.read,
        isRead: true,
      ),
      Message(
        id: 'msg_7',
        conversationId: conv2.id,
        senderId: _currentUserId,
        senderName: _currentUserName,
        text: 'I have 2 years of experience with React Native, building e-commerce and social media apps.',
        timestamp: now.subtract(const Duration(days: 1)),
        status: MessageStatus.read,
        isRead: false,
      ),
    ];

    final lastMsg2 = _messagesByConversation[conv2.id]!.last;
    _conversations[1] = conv2.copyWith(lastMessage: lastMsg2);

    // Conversation 3: With InnovateLabs
    final conv3 = Conversation(
      id: 'conv_3',
      participantId: 'emp_3',
      participantName: 'Emily Davis',
      participantRole: 'employer',
      jobId: 'job_3',
      jobTitle: 'Flutter Engineer',
      lastActivity: now.subtract(const Duration(days: 3)),
      unreadCount: 0,
    );
    _conversations.add(conv3);

    _messagesByConversation[conv3.id] = [
      Message(
        id: 'msg_8',
        conversationId: conv3.id,
        senderId: 'emp_3',
        senderName: 'Emily Davis',
        text: 'Thank you for your application. We\'ll review it and get back to you soon.',
        timestamp: now.subtract(const Duration(days: 3)),
        status: MessageStatus.read,
        isRead: true,
      ),
    ];

    final lastMsg3 = _messagesByConversation[conv3.id]!.last;
    _conversations[2] = conv3.copyWith(lastMessage: lastMsg3);
  }

  void _loadMockEmployerConversations() {
    final now = DateTime.now();

    // Conversation 1: With candidate
    final conv1 = Conversation(
      id: 'conv_1',
      participantId: 'cand_1',
      participantName: 'John Doe',
      participantRole: 'candidate',
      jobId: 'job_1',
      jobTitle: 'Senior Flutter Developer',
      lastActivity: now.subtract(const Duration(hours: 1)),
      unreadCount: 1,
    );
    _conversations.add(conv1);

    _messagesByConversation[conv1.id] = [
      Message(
        id: 'msg_1',
        conversationId: conv1.id,
        senderId: _currentUserId,
        senderName: _currentUserName,
        text: 'Hi! I reviewed your application and I\'m impressed with your background.',
        timestamp: now.subtract(const Duration(hours: 3)),
        status: MessageStatus.read,
        isRead: false,
      ),
      Message(
        id: 'msg_2',
        conversationId: conv1.id,
        senderId: 'cand_1',
        senderName: 'John Doe',
        text: 'Thank you so much! I\'m very interested in this role.',
        timestamp: now.subtract(const Duration(hours: 1)),
        status: MessageStatus.sent,
        isRead: false,
      ),
    ];

    final lastMsg1 = _messagesByConversation[conv1.id]!.last;
    _conversations[0] = conv1.copyWith(lastMessage: lastMsg1);

    // Conversation 2: Another candidate
    final conv2 = Conversation(
      id: 'conv_2',
      participantId: 'cand_2',
      participantName: 'Jane Smith',
      participantRole: 'candidate',
      jobId: 'job_2',
      jobTitle: 'Mobile App Developer',
      lastActivity: now.subtract(const Duration(days: 1)),
      unreadCount: 0,
    );
    _conversations.add(conv2);

    _messagesByConversation[conv2.id] = [
      Message(
        id: 'msg_3',
        conversationId: conv2.id,
        senderId: 'cand_2',
        senderName: 'Jane Smith',
        text: 'Hello, I have some questions about the position.',
        timestamp: now.subtract(const Duration(days: 2)),
        status: MessageStatus.read,
        isRead: true,
      ),
      Message(
        id: 'msg_4',
        conversationId: conv2.id,
        senderId: _currentUserId,
        senderName: _currentUserName,
        text: 'Of course! Feel free to ask anything.',
        timestamp: now.subtract(const Duration(days: 1)),
        status: MessageStatus.read,
        isRead: false,
      ),
    ];

    final lastMsg2 = _messagesByConversation[conv2.id]!.last;
    _conversations[1] = conv2.copyWith(lastMessage: lastMsg2);
  }

  /// Clear all data (for testing/logout)
  void clear() {
    _conversations.clear();
    _messagesByConversation.clear();
  }
}
