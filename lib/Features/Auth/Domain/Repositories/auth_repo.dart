import 'package:dae/Core/Errors/failure.dart';
import 'package:dae/Features/Auth/Domain/Entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<ServerFailure, UserEntity>> register(
    String name,
    String email,
    String password,
    String confirmPassword,
    String gender,
    String role,
  );
  Future<Either<ServerFailure, UserEntity>> login(
    String email,
    String password,
  );
  Future<void> logOut();
}
