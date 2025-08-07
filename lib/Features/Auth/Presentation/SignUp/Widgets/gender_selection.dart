import 'package:dae/Core/Controllers/user_role.controller.dart';
import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class GenderSelection extends StatelessWidget {
  final String imageUrl;
  final String gender;
  final UserSelectionController? controller;

  const GenderSelection({
    super.key,
    required this.imageUrl,
    required this.gender,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final UserSelectionController userController =
        controller ?? Get.find<UserSelectionController>();

    return Obx(
      () => Row(
        children: [
          Checkbox(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
            fillColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.primaryColor;
              }
              return null;
            }),
            value: userController.isGenderSelected(gender),
            onChanged: (bool? value) {
              userController.selectGender(gender);
            },
          ),
          SvgPicture.asset(imageUrl),
          SizedBox(width: 10),
          Text(gender, style: AppTextStyle.mediumText),
        ],
      ),
    );
  }
}
