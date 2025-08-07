import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:flutter/material.dart';

class SignTrigers extends StatefulWidget {
  final void Function()? onTap;
  final bool isClicked;
  final Widget child;
  const SignTrigers({
    super.key,
    this.onTap,
    required this.isClicked,
    required this.child,
  });

  @override
  State<SignTrigers> createState() => _SignTrigersState();
}

class _SignTrigersState extends State<SignTrigers> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(child: widget.child),
      ),
    );
  }
}
