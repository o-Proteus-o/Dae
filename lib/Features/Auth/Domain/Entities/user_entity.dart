class UserEntity {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final String gender;
  final String role;

  UserEntity({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.gender,
    required this.role,
  });
}
