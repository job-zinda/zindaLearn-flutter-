import 'dart:convert';
import 'package:http/http.dart' as http;

class ContactService {
  final String baseUrl = "http://localhost:5000/api"; // change later

  Future<bool> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/contact"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"message": message}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }
}