import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:flutter/material.dart';

class AppTextStyle {
  static const String cairoFont = 'Cairo';
  static const String tajawalFont = 'Tajawal';

  static const TextStyle bigText = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w500,
    fontFamily: tajawalFont,
  );

  static const TextStyle mainStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    fontFamily: cairoFont,
  );

  static const TextStyle secondaryStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontFamily: cairoFont,
  );
  static const TextStyle usuallText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontFamily: cairoFont,
  );
  static const TextStyle text = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: cairoFont,
  );
  static const TextStyle bottonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontFamily: cairoFont,
  );
  static const TextStyle mediumText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontFamily: cairoFont,
  );
  static const TextStyle mediumSizeText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontFamily: cairoFont,
  );
  static const TextStyle coloredText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    fontFamily: cairoFont,
  );
  static const TextStyle timeText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontFamily: cairoFont,
  );
  static const TextStyle hiText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontFamily: cairoFont,
    color: AppColors.primaryColor,
  );
  static const TextStyle subtitleText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: cairoFont,
  );
  static const TextStyle prayeTimerText = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    fontFamily: cairoFont,
  );
}
