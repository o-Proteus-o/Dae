import 'package:dae/Core/Controllers/user_role.controller.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:dae/Features/Auth/Presentation/Cubits/sign_up_cubit/sign_up_cubit.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/Widgets/gender_selection.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/Widgets/role_drop_down.dart';
import 'package:dae/Features/Auth/Presentation/SignUp/Widgets/upload_document_section.dart';
import 'package:dae/Features/Users_role_men/Presentation/Student/male_student_screen.dart';
import 'package:dae/Shared/Widgets/custom_pass_field.dart';
import 'package:dae/Shared/Widgets/custom_text_field.dart';
import 'package:dae/Shared/Widgets/enter_triger.dart';
import 'package:dae/Shared/Widgets/sign_in_or_sign_up.dart';
import 'package:dae/Shared/Widgets/sign_text_welcomr.dart';
import 'package:dae/Shared/Widgets/warning_text_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class SignUpScreenBody extends StatefulWidget {
  const SignUpScreenBody({super.key});

  @override
  State<SignUpScreenBody> createState() => _SignUpScreenBodyState();
}

class _SignUpScreenBodyState extends State<SignUpScreenBody> {
  final UserSelectionController userController = Get.put(
    UserSelectionController(),
  );
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordController2 = TextEditingController();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  bool isClicked = false;
  String password = '', password2 = '', email = '', name = '';

  void _onSubmit() {
    setState(() => isClicked = true);

    // Check if gender and role are selected before proceeding
    if (userController.selectedGender.value == null ||
        userController.selectedRole.value == null) {
      setState(() => isClicked = false);
      Get.snackbar(
        "خطأ",
        "يرجى اختيار الجنس والدور",
        backgroundColor: Colors.red.withAlpha(50),
        animationDuration: Duration(milliseconds: 500),
        duration: Duration(seconds: 2),
      );
      return;
    }

    if (formKey.currentState?.validate() ?? false) {
      formKey.currentState?.save();
      context.read<SignUpCubit>().signUpWithEmailAndPassword(
        nameUser: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        confirmPassword: passwordController2.text,
        gender: userController.selectedGender.value ?? '',
        role: userController.selectedRole.value?.id ?? '',
      );
      autovalidateMode = AutovalidateMode.disabled;
      // final selectedGender = userController.getSelectedGender();
      // final selectedRole = userController.getSelectedRole();
      // if (selectedGender != null && selectedRole != null) {
      //   userController.isFormValid()
      //       ? userController.navigateBasedOnSelection(name)
      //       : Get.snackbar(
      //           "عذرا",
      //           "يرجى ملء جميع الحقول بشكل صحيح",
      //           snackPosition: SnackPosition.BOTTOM,
      //           duration: Duration(seconds: 2),
      //           animationDuration: Duration(milliseconds: 500),
      //           backgroundColor: Colors.red.withAlpha(50),
      //         );
      // } else {
      //   Get.snackbar(
      //     "عذرا",
      //     "يرجى اختيار الجنس أو الدور",
      //     snackPosition: SnackPosition.BOTTOM,
      //     backgroundColor: Colors.red.withAlpha(50),
      //   );
      // }
    } else {
      autovalidateMode = AutovalidateMode.always;
      Get.snackbar(
        "خطأ",
        "تحقق من صحة البيانات المدخلة",
        backgroundColor: Colors.red.withAlpha(50),
        animationDuration: Duration(milliseconds: 500),
        duration: Duration(seconds: 2),
      );
    }
    setState(() => isClicked = false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpLoading) {
          setState(() => isClicked = true);
        } else if (state is SignUpSuccess && userController.isFormValid()) {
          setState(() => isClicked = false);
          userController.navigateBasedOnSelection(nameController.text);
        } else if (state is SignUpFailed) {
          setState(() => isClicked = false);
          Get.snackbar("خطأ", state.errMessage);
        } else {
          setState(() => isClicked = false);
          Get.snackbar("خطأ", state.toString());
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: Form(
            autovalidateMode: autovalidateMode,
            key: formKey,
            child: SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/background2.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),
                      const SignWelcomingText(
                        text: "إنشاء حساب",
                        subText: "أدخل إسمك و بريدك الإلكتروني و كلمة السر",
                      ),
                      const SizedBox(height: 20),
                      RoleDropdown(controller: userController),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        controller: nameController,
                        onSaved: (value) => name = value ?? '',
                        text: "إسمك",
                        hintText: "أدخل إسمك",
                      ),
                      CustomTextFormField(
                        controller: emailController,
                        onSaved: (value) => email = value ?? '',
                        text: "بريدك الالكتروني",
                        hintText: "أدخل بريدك الالكتروني",
                      ),
                      SizedBox(height: 20),
                      CustomPassTextField(
                        controller: passwordController,
                        onSaved: (value) => password = value ?? '',
                        passText: "كلمة السر",
                        passHintText: "ادخل كلمة السر",
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return 'هذا الحقل مطلوب';
                          }
                          if (val.length < 8) {
                            return 'كلمة السر يجب أن تكون 8 أحرف على الأقل';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      const WarningTextInput(),
                      const SizedBox(height: 20),
                      CustomPassTextField(
                        controller: passwordController2,
                        onSaved: (value) =>
                            password2 = passwordController2.text,
                        passText: "كلمة السر",
                        passHintText: "أدخل كلمة السر",
                        validator: (valeu) {
                          if (valeu == null || valeu.isEmpty) {
                            return 'هذا الحقل مطلوب';
                          }
                          if (valeu != passwordController.text) {
                            return 'كلمة السر غير متطابقة';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      Column(
                        children: [
                          GenderSelection(
                            gender: "رجل",
                            imageUrl: "assets/icons/muslim.svg",
                            controller: userController,
                          ),
                          const SizedBox(height: 10),
                          GenderSelection(
                            gender: "إمرة",
                            imageUrl: "assets/icons/niqab.svg",
                            controller: userController,
                          ),
                          const SizedBox(height: 15),
                          DocumentUploadSection(controller: userController),
                          const SizedBox(height: 15),
                        ],
                      ),
                      Column(
                        children: [
                          SignTrigers(
                            isClicked: isClicked,
                            onTap: _onSubmit,
                            child: !isClicked
                                ? Text(
                                    "تسجيل الدخول",
                                    style: AppTextStyle.bottonText.copyWith(
                                      color: Colors.white,
                                    ),
                                  )
                                : CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                          ),
                          const SizedBox(height: 20),
                          SignInOrSignUp(
                            firstText: " لديك حساب مسبقا؟",
                            secText: "تسجيل الدخول",
                            onTap: () => Get.back(),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
