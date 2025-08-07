import 'package:dae/Features/Auth/Domain/Entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.name,
    required super.email,
    required super.password,
    required super.confirmPassword,
    required super.gender,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> user) {
    return UserModel(
      name: user['name'],
      email: user['email'],
      password: user['password'],
      confirmPassword: user['confirmPassword'],
      gender: user['gender'],
      role: user['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'gender': gender,
      'role': role,
    };
  }
}
