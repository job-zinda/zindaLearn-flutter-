import '../models/user_model.dart';

class AuthService {
  // LOGIN API
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    //  Replace with real API
    if (email == "test@gmail.com" && password == "123456") {
      return true;
    }

    return false;
  }

  // REGISTER API
  Future<bool> register(UserModel user, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    //  Send user.toJson() to backend later
    return true;
  }

  // FORGOT PASSWORD API
  Future<bool> forgotPassword(String email) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  // ReseT PASSWORD API
  Future<bool> resetPassword(String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}
