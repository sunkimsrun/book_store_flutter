/// Model representing a user of the app.
class User {
  final String name;
  final String email;
  final String password; // In-memory demo only
  final String gender;
  final String phone;
  final String imagePath;

  const User({
    required this.name,
    required this.email,
    required this.password,
    this.gender = '',
    this.phone = '',
    this.imagePath = '',
  });

  User copyWith({
    String? name,
    String? email,
    String? password,
    String? gender,
    String? phone,
    String? imagePath,
  }) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
