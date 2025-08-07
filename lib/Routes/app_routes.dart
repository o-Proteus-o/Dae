import 'package:dae/Features/Auth/Presentation/SignIn/sign_in_screen.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/sign_up_screen.dart';
import 'package:dae/Features/Start/Splash/splash_screen.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoute(RouteSettings setting) {
  switch (setting.name) {
    case SplashScreen.splash:
      return MaterialPageRoute(builder: (context) => const SplashScreen());
    case SignInScreen.signin:
      return MaterialPageRoute(builder: (context) => const SignInScreen());
    case SignUpScreen.register:
      return MaterialPageRoute(builder: (context) => const SignUpScreen());
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
