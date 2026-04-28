class UserModel {
  final String username;
  final String email;
  final String role;
  final bool enabled;

  UserModel({
    required this.username,
    required this.email,
    required this.role,
    required this.enabled,
  });

  factory UserModel.fromJson(
      Map<String,dynamic> json) {

    return UserModel(
      username: json["username"],
      email: json["email"],
      role: json["role"],
      enabled: json["enabled"],
    );
  }

  Map<String,dynamic> toJson() {
    return {
      "username": username,
      "email": email,
      "role": role,
      "enabled": enabled,
    };
  }
}