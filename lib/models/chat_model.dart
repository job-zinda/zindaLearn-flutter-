class ChatMessage {
  final String message;
  final bool isUser;
  final String time;

  ChatMessage({
    required this.message,
    required this.isUser,
    required this.time,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      message: json["message"] ?? "",
      isUser: json["isUser"] ?? false,
      time: json["time"] ?? "",
    );
  }
}