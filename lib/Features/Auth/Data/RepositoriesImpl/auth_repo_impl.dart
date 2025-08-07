import 'dart:developer';

import 'package:dae/Core/Errors/exeptions.dart';
import 'package:dae/Core/Errors/failure.dart';
// import 'package:dae/Features/Auth/Data/DataSource/Remote/auth_api.dart';
import 'package:dae/Features/Auth/Data/DataSource/Remote/mock_api_service.dart';
import 'package:dae/Features/Auth/Data/Model/user_model.dart';
import 'package:dae/Features/Auth/Domain/Entities/user_entity.dart';
import 'package:dae/Features/Auth/Domain/Repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl extends AuthRepo {
  // final AuthService authService;
  final MockAuthService mockAuthService;

  AuthRepoImpl({required this.mockAuthService});

  @override
  Future<Either<ServerFailure, UserEntity>> register(
    String name,
    String email,
    String password,
    String confirmPassword,
    String gender,
    String role,
  ) async {
    try {
      var user = await mockAuthService.register(
        name: name.trim(),
        email: email.trim(),
        password: password.trim(),
        confirmPassword: password.trim(),
        gender: gender,
        role: role,
      );

      return right(UserModel.fromJson(user));
    } on MyException catch (e) {
      return left(ServerFailure(e.toString()));
    } catch (e) {
      log(e.toString());
      return left(ServerFailure("There was an error signing in $e"));
    }
  }

  @override
  Future<Either<ServerFailure, UserEntity>> login(
    String email,
    String password,
  ) async {
    try {
      var user = await mockAuthService.login(email: email, password: password);
      return right(UserModel.fromJson(user));
    } on MyException catch (e) {
      return left(ServerFailure(e.toString()));
    } catch (e) {
      log(e.toString());
      return left(ServerFailure("There was an error signing in $e"));
    }
  }

  @override
  Future<void> logOut() async {
    await mockAuthService.logout();
  }
}
