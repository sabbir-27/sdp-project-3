import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  // Dummy chat messages
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hello! I have a question about my order.', 'isMe': false, 'time': '10:40 AM'},
    {'text': 'Hi there! How can I help you?', 'isMe': true, 'time': '10:41 AM'},
    {'text': 'I received a damaged product. The screen is cracked.', 'isMe': false, 'time': '10:42 AM'},
    {'text': 'Oh no, I am so sorry to hear that! Could you please provide your order number?', 'isMe': true, 'time': '10:43 AM'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.5),
        title: const Row(
          children: [
            CircleAvatar(child: Icon(Icons.person)), // Placeholder for customer avatar
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('John Doe', style: TextStyle(fontSize: 16, color: AppColors.textDark)),
                Text('Online', style: TextStyle(fontSize: 12, color: Colors.green)),
              ],
            )
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return ChatBubble(
                    text: message['text'],
                    isMe: message['isMe'],
                    time: message['time'],
                  );
                },
              ),
            ),
            _buildMessageComposer(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageComposer() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.white.withOpacity(0.5),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Type a message...',
                border: InputBorder.none,
                filled: true,
                fillColor: Colors.white70,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send), 
            color: AppColors.primary,
            onPressed: () {
              // In a real app, send the message
              _controller.clear();
            },
          ),
        ],
      ),
    );
  }
}
