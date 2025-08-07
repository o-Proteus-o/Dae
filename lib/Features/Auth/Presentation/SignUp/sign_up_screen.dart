import 'package:dae/Features/Auth/Domain/Repositories/auth_repo.dart';
import 'package:dae/Features/Auth/Presentation/Cubits/sign_up_cubit/sign_up_cubit.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/Widgets/sign_up_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  static const register = 'signup';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(GetIt.I<AuthRepo>()),
      child: SignUpScreenBody(),
    );
  }
}
