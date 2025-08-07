import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppBarWidgets extends StatelessWidget {
  const AppBarWidgets({super.key, required this.name});

  final dynamic name;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // expandedHeight: ,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.backgroundAppColor,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  blurRadius: BorderSide.strokeAlignOutside,
                  color: AppColors.secondaryColor,
                ),
              ],
            ),
            child: SvgPicture.asset("assets/icons/notificationbell.svg"),
          ),
        ),
      ],
      backgroundColor: AppColors.backgroundAppColor,
      title: Column(
        children: [
          Text("أهلا بك", style: AppTextStyle.hiText),
          SizedBox(height: 5),
          Text(name, style: AppTextStyle.bottonText),
        ],
      ),
    );
  }
}
