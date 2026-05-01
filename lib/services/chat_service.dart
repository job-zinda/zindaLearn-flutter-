import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:zindaonlinetution/models/chat_model.dart';

class ChatService {
  final String baseUrl = "http://localhost:5000/api";

  // GET CHAT HISTORY
  Future<List<ChatMessage>> getMessages() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/messages"));

      final data = jsonDecode(res.body);

      return List<ChatMessage>.from(
        data.map((e) => ChatMessage.fromJson(e)),
      );
    } catch (e) {
      return [];
    }
  }

  // SEND MESSAGE
  Future<bool> sendMessage(String message) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/send_message"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"message": message}),
      );

      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}