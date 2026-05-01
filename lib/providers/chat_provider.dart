import 'package:flutter/material.dart';
import 'package:zindaonlinetution/models/chat_model.dart';
import '../services/chat_service.dart';

class ChatProvider extends ChangeNotifier {
  final ChatService _service = ChatService();

  List<ChatMessage> messages = [];
  bool isLoading = false;

  // LOAD CHAT
  Future<void> loadMessages() async {
    isLoading = true;
    notifyListeners();

    messages = await _service.getMessages();

    isLoading = false;
    notifyListeners();
  }

  // SEND MESSAGE
  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;

    final newMsg = ChatMessage(
      message: text,
      isUser: true,
      time: "Now",
    );

    messages.add(newMsg);
    notifyListeners();

    await _service.sendMessage(text);

    // OPTIONAL: simulate admin reply
    messages.add(
      ChatMessage(
        message: "Admin will reply soon",
        isUser: false,
        time: "Now",
      ),
    );

    notifyListeners();
  }
}