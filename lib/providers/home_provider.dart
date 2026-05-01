import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  bool isLoading = false;

  List<String> banners = [];
  List<Map<String, String>> testimonials = [];
  List<Map<String, String>> categories = [];

  /// 🔄 FETCH HOME DATA (API READY)
  Future<void> fetchHome() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    // 👉 Replace with API later
    banners = [
    "https://images.unsplash.com/photo-1588072432836-e10032774350",
  "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
  "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
    ];

    testimonials = [
      {
        "name": "Rahul",
        "text": "Great teachers and amazing experience!"
      },
      {
        "name": "Aisha",
        "text": "Loved the classes and flexibility."
      }
    ];

    categories = [
      {"title": "Online Tuition", "icon": "school"},
      {"title": "Talent Courses", "icon": "palette"},
      {"title": "Skill Courses", "icon": "build"},
    ];

    isLoading = false;
    notifyListeners();
  }
}