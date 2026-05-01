class ContactModel {
  final String message;

  ContactModel({required this.message});

  Map<String, dynamic> toJson() {
    return {
      "message": message,
    };
  }
}