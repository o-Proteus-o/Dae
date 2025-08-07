import 'package:bloc/bloc.dart';
import 'package:dae/Features/Auth/Domain/Entities/user_entity.dart';
import 'package:dae/Features/Auth/Domain/Repositories/auth_repo.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.authRepo) : super(SignUpInitial());

  final AuthRepo authRepo;

  Future<void> signUpWithEmailAndPassword({
    required String nameUser,
    required String email,
    required String password,
    required String confirmPassword,

    required String gender,
    required String role,
  }) async {
    emit(SignUpLoading());

    final result = await authRepo.register(
      nameUser.trim(),
      email.trim(),
      password.trim(),
      confirmPassword,
      gender,
      role,
    );

    result.fold(
      (failure) => emit(SignUpFailed(failure.message)),
      (user) => emit(SignUpSuccess(user)),
    );
  }
}
