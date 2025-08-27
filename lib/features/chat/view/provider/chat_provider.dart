import 'package:flutter/material.dart';
import '../../data/model/chat_model.dart';

class ChatProvider extends ChangeNotifier {
  final TextEditingController messageController = TextEditingController();
  final List<ChatMessage> messages = [
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text.',
      isUser: false,
      time: '4:56 pm',
      senderName: 'Context Bot',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a',
      isUser: true,
      time: '4:56 pm',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text.',
      isUser: false,
      time: '4:56 pm',
      senderName: 'Context Bot',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a',
      isUser: true,
      time: '4:56 pm',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a',
      isUser: true,
      time: '4:56 pm',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text. Lorem Ipsem is a dummy text.',
      isUser: false,
      time: '4:56 pm',
      senderName: 'Context Bot',
    ),
    ChatMessage(
      text: 'Lorem Ipsem is a dummy text. Lorem Ipsem is a',
      isUser: true,
      time: '4:56 pm',
    ),
  ];

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;
    
    final newMessage = ChatMessage(
      text: messageController.text.trim(),
      isUser: true,
      time: '4:56 pm',
    );
    
    messages.add(newMessage);
    messageController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }
}