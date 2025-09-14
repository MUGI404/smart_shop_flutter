class UserModel {
  final String uid;
  final String email;
  final String role;
  final String username;

  UserModel( {
    required this.username,
    required this.uid,
    required this.email,
    required this.role,
  });

  factory UserModel.fromDocument(String uid, Map<String, dynamic> doc) {
    return UserModel(
      uid: uid,
      email: doc['email'] ?? '',
      username: doc['username'] ?? '',
      role: doc['role'] ?? 'user',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'role': role,
    };
  }
}