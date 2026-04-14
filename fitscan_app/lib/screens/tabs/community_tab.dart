import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

// Mock ChatMessage model for UI preview
class MockChatMessage {
  final String text;
  final String senderId;
  final String senderName;
  final DateTime timestamp;
  final bool isAi;

  MockChatMessage({
    required this.text,
    required this.senderId,
    required this.senderName,
    required this.timestamp,
    this.isAi = false,
  });
}

class CommunityTab extends StatefulWidget {
  const CommunityTab({super.key});

  @override
  State<CommunityTab> createState() => _CommunityTabState();
}

class _CommunityTabState extends State<CommunityTab> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _messageController = TextEditingController();

  // Local lists to store messages for UI preview
  final List<MockChatMessage> _globalMessages = [
    MockChatMessage(text: "Hey everyone! Just finished a 5k run! 🏃‍♂️", senderId: "1", senderName: "Alex", timestamp: DateTime.now().subtract(const Duration(minutes: 5))),
    MockChatMessage(text: "Great job Alex! Keep it up!", senderId: "2", senderName: "Sarah", timestamp: DateTime.now().subtract(const Duration(minutes: 2))),
  ];

  final List<MockChatMessage> _coachMessages = [
    MockChatMessage(
      text: "Hello! I'm your AI Fitness Coach. How can I help you today?",
      senderId: 'ai',
      senderName: 'Coach',
      timestamp: DateTime.now(),
      isAi: true,
    )
  ];

  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<void> _sendToGlobalChat() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _globalMessages.insert(0, MockChatMessage(
        text: text,
        senderId: "me",
        senderName: "Damian Wayne",
        timestamp: DateTime.now(),
      ));
      _messageController.clear();
    });
  }

  Future<void> _sendToCoach() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _coachMessages.add(MockChatMessage(
        text: text,
        senderId: "me",
        senderName: "Damian Wayne",
        timestamp: DateTime.now(),
        isAi: false,
      ));
      _messageController.clear();
      _isTyping = true;
    });

    // Simulate AI Coach response
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isTyping = false;
        _coachMessages.add(MockChatMessage(
          text: "That sounds like a great plan! Consistency is key to reaching your goals.",
          senderId: 'ai',
          senderName: 'Coach',
          timestamp: DateTime.now(),
          isAi: true,
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Community', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF10B981),
          indicatorWeight: 3,
          labelColor: const Color(0xFF10B981),
          unselectedLabelColor: const Color(0xFF94A3B8),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          tabs: const [Tab(text: 'Global Chat'), Tab(text: 'AI Coach')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGlobalChat(),
          _buildCoachInterface(),
        ],
      ),
    );
  }

  Widget _buildGlobalChat() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: _globalMessages.length,
            itemBuilder: (context, index) => _buildMessageBubble(_globalMessages[index]),
          ),
        ),
        _buildInputArea(_sendToGlobalChat),
      ],
    );
  }

  Widget _buildCoachInterface() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: _coachMessages.length,
            itemBuilder: (context, index) => _buildMessageBubble(_coachMessages[index]),
          ),
        ),
        if (_isTyping)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              children: [
                const SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF10B981)),
                ),
                const SizedBox(width: 12),
                Text('Coach is thinking...', style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        _buildInputArea(_sendToCoach),
      ],
    );
  }

  Widget _buildMessageBubble(MockChatMessage msg) {
    final isMe = msg.senderId == "me";
    final isAi = msg.isAi;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!isMe)
            Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 4),
              child: Text(
                msg.senderName,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF64748B)),
              ),
            ),
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF10B981) : (isAi ? const Color(0xFFF1F5F9) : const Color(0xFFF8FAFC)),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(20),
                topRight: const Radius.circular(20),
                bottomLeft: Radius.circular(isMe ? 20 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Text(
              msg.text,
              style: TextStyle(
                color: isMe ? Colors.white : const Color(0xFF1E293B),
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea(VoidCallback onSend) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
          ]
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _messageController,
                onSubmitted: (_) => onSend(),
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: TextStyle(color: Color(0xFF94A3B8)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onSend,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}