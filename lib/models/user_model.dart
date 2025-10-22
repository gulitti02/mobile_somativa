// Minimal user model
class UserModel {
  final String id;
  final String email;

  UserModel({required this.id, required this.email});

  factory UserModel.fromMap(Map<String, dynamic> m, String id) =>
      UserModel(id: id, email: m['email'] ?? '');
}
