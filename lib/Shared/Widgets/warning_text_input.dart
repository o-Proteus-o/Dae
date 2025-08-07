import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WarningTextInput extends StatelessWidget {
  const WarningTextInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset("assets/icons/SignInSealWarning.svg"),
        SizedBox(width: 10),
        Text(
          "يجب ان تحتوي كلمة السر علي 8 ارقم اقل شياء",
          style: AppTextStyle.coloredText.copyWith(
            color: Color(0xFFFFC24C),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
