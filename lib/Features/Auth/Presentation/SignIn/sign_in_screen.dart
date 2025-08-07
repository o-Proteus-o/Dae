import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/sign_up_screen.dart';
import 'package:dae/Shared/Widgets/custom_pass_field.dart';
import 'package:dae/Shared/Widgets/custom_text_field.dart';
import 'package:dae/Shared/Widgets/enter_triger.dart';
import 'package:dae/Shared/Widgets/sign_in_or_sign_up.dart';
import 'package:dae/Shared/Widgets/sign_text_welcomr.dart';
import 'package:dae/Shared/Widgets/warning_text_input.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static const signin = 'login';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background2.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Spacer(),
              SignWelcomingText(
                text: "تسجيل الدخول",
                subText: "أدخل إسمك و كلمة السر",
              ),
              SizedBox(height: 50),
              CustomTextFormField(
                controller: emailController,
                onSaved: onSaved,
                text: "بريدك الالكتروني",
                hintText: "أدخل بريدك الالكتروني",
              ),
              SizedBox(height: 20),
              CustomPassTextField(
                controller: passwordController,
                onSaved: onSaved,
                passText: "كلمة السر",
                passHintText: "ادخل كلمة السر",
              ),
              SizedBox(height: 10),
              WarningTextInput(),
              Spacer(flex: 3),
              Column(
                children: [
                  SignTrigers(
                    isClicked: false,
                    onTap: () {
                      Get.bottomSheet(
                        BottomSheet(
                          enableDrag: false,
                          onClosing: () {},
                          builder: (context) {
                            return Container();
                          },
                        ),
                      );
                    },
                    child: Text(
                      "تسجيل الدخول",
                      style: AppTextStyle.bottonText.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SignInOrSignUp(
                    firstText: "ليس لديك حساب؟",
                    secText: "إنشاء حساب",
                    onTap: () {
                      Get.to(
                        () => SignUpScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
