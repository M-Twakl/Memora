import '../../../../core/constants/app_assets.dart';

/// Represents a single message in a 1-on-1 chat session.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.isDoctor,
    this.timestamp = '18:23',
    this.isTypingIndicator = false,
  });

  final String id;
  final String text;

  /// Whether the message is sent by the doctor (incoming) or patient (outgoing).
  final bool isDoctor;

  final String timestamp;
  final bool isTypingIndicator;

  ChatMessage copyWith({
    String? id,
    String? text,
    bool? isDoctor,
    String? timestamp,
    bool? isTypingIndicator,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      isDoctor: isDoctor ?? this.isDoctor,
      timestamp: timestamp ?? this.timestamp,
      isTypingIndicator: isTypingIndicator ?? this.isTypingIndicator,
    );
  }
}

/// Represents a doctor chat conversation item in the inbox.
class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorImage,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isTyping = false,
    this.isOnline = true,
    this.messages = const [],
  });

  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorImage;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final bool isPinned;
  final bool isTyping;
  final bool isOnline;
  final List<ChatMessage> messages;

  ChatConversation copyWith({
    String? id,
    String? doctorId,
    String? doctorName,
    String? doctorImage,
    String? lastMessage,
    String? lastMessageTime,
    int? unreadCount,
    bool? isPinned,
    bool? isTyping,
    bool? isOnline,
    List<ChatMessage>? messages,
  }) {
    return ChatConversation(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorImage: doctorImage ?? this.doctorImage,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      isPinned: isPinned ?? this.isPinned,
      isTyping: isTyping ?? this.isTyping,
      isOnline: isOnline ?? this.isOnline,
      messages: messages ?? this.messages,
    );
  }

  /// Default mock conversations matching Figma Frame 1:2673 & 1:2618.
  static List<ChatConversation> mockConversations = [
    ChatConversation(
      id: 'conv_1',
      doctorId: 'doc_asmaa',
      doctorName: 'Dr. Asmaa Ali',
      doctorImage: AppAssets.doctorAsmaaAli,
      lastMessage: 'Typing...',
      lastMessageTime: '18:23',
      unreadCount: 1,
      isPinned: true,
      isTyping: true,
      isOnline: true,
      messages: const [
        ChatMessage(
          id: 'm1',
          text: 'Hello doctor, I’ve had a red itchy rash on my arm for 3 days.',
          isDoctor: false,
        ),
        ChatMessage(
          id: 'm2',
          text: 'Hello Ahmed, thanks for reaching out.',
          isDoctor: true,
        ),
        ChatMessage(
          id: 'm3',
          text: 'Is the rash spreading, or is it staying in one area?',
          isDoctor: true,
        ),
        ChatMessage(
          id: 'm4',
          text: 'It’s spreading a little, and it gets worse at night.',
          isDoctor: false,
        ),
        ChatMessage(
          id: 'm5',
          text:
              'Got it. Have you started any new soap, lotion, or medication recently?',
          isDoctor: true,
        ),
        ChatMessage(
          id: 'm6',
          text: 'Yes, I changed my body wash last week.',
          isDoctor: false,
        ),
        ChatMessage(
          id: 'm7',
          text: '',
          isDoctor: true,
          isTypingIndicator: true,
        ),
      ],
    ),
    const ChatConversation(
      id: 'conv_2',
      doctorId: 'doc_ahmed',
      doctorName: 'Dr. Ahmed Hassan',
      doctorImage: AppAssets.doctorAhmedHassan,
      lastMessage: 'Send 4h ago',
      lastMessageTime: '18:23',
      unreadCount: 0,
      isPinned: false,
      isTyping: false,
      isOnline: false,
    ),
    const ChatConversation(
      id: 'conv_3',
      doctorId: 'doc_mai',
      doctorName: 'Dr. Mai Omar',
      doctorImage: AppAssets.doctorMaiOmar,
      lastMessage: 'Hello Ahmed, thanks for reaching ...',
      lastMessageTime: '18:23',
      unreadCount: 1,
      isPinned: false,
      isTyping: false,
      isOnline: true,
    ),
    const ChatConversation(
      id: 'conv_4',
      doctorId: 'doc_sarah',
      doctorName: 'Dr. Sarah Ahmed',
      doctorImage: AppAssets.doctorSarahProfile,
      lastMessage: 'Send 24h ago',
      lastMessageTime: '18:23',
      unreadCount: 0,
      isPinned: false,
      isTyping: false,
      isOnline: false,
    ),
    const ChatConversation(
      id: 'conv_5',
      doctorId: 'doc_youssef',
      doctorName: 'Dr. Youssef Nabil',
      doctorImage: AppAssets.doctorYoussefNabil,
      lastMessage: 'Send Sunday',
      lastMessageTime: '18:23',
      unreadCount: 0,
      isPinned: false,
      isTyping: false,
      isOnline: false,
    ),
  ];
}
