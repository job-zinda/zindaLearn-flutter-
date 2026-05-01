import 'package:flutter/material.dart';
import '../services/contact_service.dart';

class ContactProvider extends ChangeNotifier {
  final ContactService _service = ContactService();

  bool isLoading = false;

  Future<void> sendMessage({
    required String message,
    required BuildContext context,
    bool popOnSuccess = true,
  }) async {
    if (message.trim().isEmpty) {
      _showMsg(context, "Message is required");
      return;
    }

    isLoading = true;
    notifyListeners();

    final success = await _service.sendMessage(message);

    isLoading = false;
    notifyListeners();

    if (success) {
      _showMsg(context, "Message sent successfully");
      if (popOnSuccess) {
        Navigator.pop(context);
      }
    } else {
      _showMsg(context, "Failed to send message");
    }
  }

  void _showMsg(BuildContext context, String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }
}