class UserModel {
  final String name;
  final String email;
  final String syllabus;

  UserModel({
    required this.name,
    required this.email,
    required this.syllabus,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "syllabus": syllabus,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      email: json["email"],
      syllabus: json["syllabus"],
    );
  }
}