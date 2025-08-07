import 'package:dae/Shared/Widgets/custom_pass_field.dart';
import 'package:dae/Shared/Widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class MainTextFields extends StatelessWidget {
  final AutovalidateMode autovalidateMode;
  final void Function(String?)? onSaved;
  final TextEditingController controller;

  const MainTextFields({
    super.key,
    required this.autovalidateMode,
    this.onSaved,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 20),
        CustomTextFormField(
          controller: controller,
          onSaved: onSaved,
          text: "بريدك الالكتروني",
          hintText: "أدخل بريدك الالكتروني",
        ),
        SizedBox(height: 20),
        CustomPassTextField(
          controller: controller,
          onSaved: onSaved,
          passText: "كلمة السر",
          passHintText: "ادخل كلمة السر",
        ),
      ],
    );
  }
}
