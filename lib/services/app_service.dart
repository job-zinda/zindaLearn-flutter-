class AppService {
  Future<List<String>> getLearningTypes() async {
    await Future.delayed(const Duration(seconds: 1));

    return ["group", "one"]; // replace with real API later
  }

  Future<List<String>> getClasses() async {
    await Future.delayed(const Duration(seconds: 1));
    return ["1-4", "5-7", "8-10", "11-12"];
  }
}

