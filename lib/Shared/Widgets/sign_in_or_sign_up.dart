import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignInOrSignUp extends StatelessWidget {
  final void Function()? onTap;
  final String firstText;
  final String secText;
  const SignInOrSignUp({
    super.key,
    this.onTap,
    required this.firstText,
    required this.secText,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: firstText,
        style: AppTextStyle.text.copyWith(color: AppColors.secondaryTextColor),
        children: [
          TextSpan(
            recognizer: TapGestureRecognizer()..onTap = onTap,
            text: secText,
            style: AppTextStyle.text.copyWith(color: AppColors.primaryColor),
          ),
        ],
      ),
    );
  }
}
