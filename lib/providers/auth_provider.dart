import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool isLoading = false;
  bool isPasswordVisible = false;
  String? selectedSyllabus;

  /// TOGGLE PASSWORD
  void togglePassword() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  /// SET SYLLABUS
  void setSyllabus(String value) {
    selectedSyllabus = value;
    notifyListeners();
  }

  /// LOGIN
  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    final success = await _service.login(email, password);

    isLoading = false;
    notifyListeners();

    if (success) {
      Navigator.pushReplacementNamed(context, "/syllabus");
    } else {
      _showError(context, "Invalid email or password");
    }
  }

  /// REGISTER
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required BuildContext context,
  }) async {
    if (password != confirmPassword) {
      _showError(context, "Passwords do not match");
      return;
    }

    if (selectedSyllabus == null) {
      _showError(context, "Select syllabus");
      return;
    }

    isLoading = true;
    notifyListeners();

    final user = UserModel(
      name: name,
      email: email,
      syllabus: selectedSyllabus!,
    );

    final success = await _service.register(user, password);

    isLoading = false;
    notifyListeners();

    if (success) {
      Navigator.pop(context);
    } else {
      _showError(context, "Registration failed");
    }
  }

  /// FORGOT PASSWORD
  Future<void> forgotPassword({
    required String email,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    final success = await _service.forgotPassword(email);

    isLoading = false;
    notifyListeners();

    if (success) {
      Navigator.pop(context); // go back to login screen

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Check your email for reset link")),
      );
    } else {
      _showError(context, "Failed to send reset link");
    }
  }

  Future<void> resetPassword({
    required String password,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    //  Replace with API later
    await Future.delayed(const Duration(seconds: 2));

    isLoading = false;
    notifyListeners();

    Navigator.pop(context);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Password reset successful")));
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
