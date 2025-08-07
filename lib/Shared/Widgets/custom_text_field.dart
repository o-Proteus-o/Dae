import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String text;
  final String hintText;
  final void Function(String?)? onSaved;
  final TextEditingController controller;

  const CustomTextFormField({
    super.key,
    required this.text,
    required this.hintText,
    this.onSaved,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 10),
          child: Text(
            text,
            style: AppTextStyle.mediumText.copyWith(
              color: AppColors.primaryTextColor,
            ),
          ),
        ),
        TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
          controller: controller,
          onSaved: onSaved,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyle.mediumText,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(18),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primaryColor),
              borderRadius: BorderRadius.circular(18),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ],
    );
  }
}
