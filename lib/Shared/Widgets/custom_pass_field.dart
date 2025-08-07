import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CustomPassTextField extends StatefulWidget {
  final String passText;
  final String passHintText;
  final void Function(String?)? onSaved;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomPassTextField({
    super.key,
    required this.passText,
    required this.passHintText,
    this.onSaved,
    required this.controller,
    this.validator,
  });

  @override
  State<CustomPassTextField> createState() => _CustomPassTextFieldState();
}

class _CustomPassTextFieldState extends State<CustomPassTextField> {
  bool _isObscured = true;
  void toggleObscureText() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 10),
          child: Text(
            widget.passText,
            style: AppTextStyle.mediumText.copyWith(
              color: AppColors.primaryTextColor,
            ),
          ),
        ),
        TextFormField(
          validator: widget.validator,
          controller: widget.controller,
          onSaved: widget.onSaved,
          obscureText: _isObscured,
          decoration: InputDecoration(
            hintText: widget.passHintText,
            suffixIcon: GestureDetector(
              onTap: toggleObscureText,
              child: Icon(_isObscured ? LucideIcons.eyeOff : LucideIcons.eye),
            ),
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
