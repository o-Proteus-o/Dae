import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';

class SignWelcomingText extends StatelessWidget {
  const SignWelcomingText({
    super.key,
    required this.text,
    required this.subText,
  });

  final String text;
  final String subText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: AppTextStyle.bigText),
        Text(subText, style: AppTextStyle.mediumText),
      ],
    );
  }
}
