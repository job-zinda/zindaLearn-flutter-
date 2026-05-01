
import 'package:flutter/material.dart';
import 'package:zindaonlinetution/services/app_service.dart';

enum AppCourseType { onlineTuition, talentBased, skillBased }

class AppProvider extends ChangeNotifier {
  final AppService _service = AppService();

  AppCourseType? selectedCourseType;
  String? selectedCourseTitle;
  String? sessionType;
  String? selectedClass;
  List<String> sessionList = [];
  List<String> classList = [];
  List<Map<String, dynamic>> teacherList = [];
  Map<String, dynamic>? selectedTeacher;

  bool isLoading = false;

  void setCourseType(AppCourseType type) {
    selectedCourseType = type;

    // reset dependent selections when switching flow
    selectedCourseTitle = null;
    sessionType = null;
    selectedClass = null;
    selectedTeacher = null;

    notifyListeners();
  }

  void setSelectedCourseTitle(String title) {
    selectedCourseTitle = title;
    selectedTeacher = null;
    notifyListeners();
  }

  Future<void> fetchSessions() async {
    isLoading = true;
    notifyListeners();

    sessionList = await _service.getLearningTypes();

    isLoading = false;
    notifyListeners();
  }
  Future<void> fetchClasses() async {
    isLoading = true;
    notifyListeners();

    classList = await _service.getClasses();

    isLoading = false;
    notifyListeners();
  }

  void setSessionType(String value) {
    sessionType = value;
    notifyListeners();
  }

  void setClass(String value) {
    selectedClass = value;
    sessionType = null; // re-pick session type for new class
    notifyListeners();
  }

  Future<void> fetchTeachers() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    // Demo teachers for all flows.
    teacherList = [
      {
        "name": "Anita Sharma",
        "subject": "Mathematics",
        "rating": 4.5,
        "description": "Expert in algebra and calculus with 5+ years experience.",
        "image": "https://randomuser.me/api/portraits/women/44.jpg",
        "courseTypes": ["online"],
        "classes": ["8-10", "11-12"],
        "sessionTypes": ["group", "one"],
      },
      {
        "name": "Rahul Verma",
        "subject": "Science",
        "rating": 4.2,
        "description": "Physics and chemistry specialist with practical teaching.",
        "image": "https://randomuser.me/api/portraits/men/32.jpg",
        "courseTypes": ["online"],
        "classes": ["5-7", "8-10"],
        "sessionTypes": ["group"],
      },
      {
        "name": "Priya Nair",
        "subject": "English",
        "rating": 4.7,
        "description": "Grammar, writing, and spoken English coaching.",
        "image": "https://randomuser.me/api/portraits/women/68.jpg",
        "courseTypes": ["online", "skill"],
        "classes": ["1-4", "5-7"],
        "sessionTypes": ["one"],
        "courses": ["Spoken English"],
      },
      {
        "name": "Aman Singh",
        "subject": "Social Science",
        "rating": 4.1,
        "description": "Concept-based learning with maps and stories.",
        "image": "https://randomuser.me/api/portraits/men/71.jpg",
        "courseTypes": ["online"],
        "classes": ["5-7"],
        "sessionTypes": ["group", "one"],
      },
      {
        "name": "Meera Iyer",
        "subject": "Music (Vocal)",
        "rating": 4.6,
        "description": "Vocal training, breathing, and rhythm practice.",
        "image": "https://randomuser.me/api/portraits/women/12.jpg",
        "courseTypes": ["talent"],
        "courses": ["Music (Vocal)"],
      },
      {
        "name": "Karthik Raj",
        "subject": "Dance",
        "rating": 4.3,
        "description": "Beginner to intermediate dance coaching.",
        "image": "https://randomuser.me/api/portraits/men/12.jpg",
        "courseTypes": ["talent"],
        "courses": ["Dance"],
      },
      {
        "name": "Sara Khan",
        "subject": "Drawing & Painting",
        "rating": 4.8,
        "description": "Sketching, shading, watercolor and acrylics.",
        "image": "https://randomuser.me/api/portraits/women/22.jpg",
        "courseTypes": ["talent"],
        "courses": ["Drawing & Painting"],
      },
      {
        "name": "Vikram Das",
        "subject": "Coding Basics",
        "rating": 4.4,
        "description": "Logic building and intro programming for kids.",
        "image": "https://randomuser.me/api/portraits/men/22.jpg",
        "courseTypes": ["skill"],
        "courses": ["Coding Basics"],
      },
      {
        "name": "Neha Kapoor",
        "subject": "Public Speaking",
        "rating": 4.2,
        "description": "Confidence, speech structure, and delivery.",
        "image": "https://randomuser.me/api/portraits/women/32.jpg",
        "courseTypes": ["skill"],
        "courses": ["Public Speaking"],
      },
    ];

    isLoading = false;
    notifyListeners();
  }

  List<Map<String, dynamic>> get filteredTeachers {
    final flow = selectedCourseType;
    if (flow == null) return teacherList;

    final requiredCourseType = switch (flow) {
      AppCourseType.onlineTuition => "online",
      AppCourseType.talentBased => "talent",
      AppCourseType.skillBased => "skill",
    };

    final cls = selectedClass;
    final session = sessionType;
    final courseTitle = selectedCourseTitle;

    return teacherList.where((t) {
      final courseTypes =
          (t["courseTypes"] as List?)?.cast<String>() ?? const <String>[];
      if (!courseTypes.contains(requiredCourseType)) return false;

      if (flow == AppCourseType.onlineTuition) {
        final classes =
            (t["classes"] as List?)?.cast<String>() ?? const <String>[];
        final sessionTypes =
            (t["sessionTypes"] as List?)?.cast<String>() ?? const <String>[];

        final okClass = cls == null ? true : classes.contains(cls);
        final okSession =
            session == null ? true : sessionTypes.contains(session);
        return okClass && okSession;
      }

      if (courseTitle == null) return true;
      final courses =
          (t["courses"] as List?)?.cast<String>() ?? const <String>[];
      return courses.contains(courseTitle);
    }).toList();
  }

  void setSelectedTeacher(Map<String, dynamic> teacher) {
    selectedTeacher = teacher;
    notifyListeners();
  }

  // Demo courses for Talent/Skill flows
  final List<Map<String, dynamic>> talentCourses = const [
    {
      "title": "Music (Vocal)",
      "subtitle": "Basics to advanced, rhythm & singing practice",
      "icon": Icons.music_note,
    },
    {
      "title": "Dance",
      "subtitle": "Freestyle + classical foundations",
      "icon": Icons.directions_run,
    },
    {
      "title": "Drawing & Painting",
      "subtitle": "Sketching, shading, colors, and creativity",
      "icon": Icons.brush,
    },
  ];

  final List<Map<String, dynamic>> skillCourses = const [
    {
      "title": "Coding Basics",
      "subtitle": "Logic building, Scratch, intro to programming",
      "icon": Icons.code,
    },
    {
      "title": "Spoken English",
      "subtitle": "Confidence + communication skills",
      "icon": Icons.record_voice_over,
    },
    {
      "title": "Public Speaking",
      "subtitle": "Stage confidence, storytelling and delivery",
      "icon": Icons.mic,
    },
  ];
}