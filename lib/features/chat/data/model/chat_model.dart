class ChatMessage {
  final String text;
  final bool isUser;
  final String time;
  final String? senderName;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
    this.senderName,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      text: map['text'] ?? '',
      isUser: map['isUser'] ?? false,
      time: map['time'] ?? '',
      senderName: map['senderName'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'isUser': isUser,
      'time': time,
      'senderName': senderName,
    };
  }
}