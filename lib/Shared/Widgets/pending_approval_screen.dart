import 'package:dae/Core/Controllers/dots_indicator.controller.dart';
import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PendingApprovalScreen extends StatelessWidget {
  const PendingApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PendingApprovalController());
    return Scaffold(
      backgroundColor: AppColors.backgroundScafflodColor,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background2.png"),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 100),
              Image.asset('assets/logo/dae_logo.png', height: 300),
              Column(
                children: [
                  Text(
                    "سيتم معالجة طلبك فور التحقق من صحة\n الملفات المرسلة وذلك قد يستغرق وقتا ",
                    style: AppTextStyle.usuallText.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "ستتلقى إشعارا فور معاينة طلبك",
                    style: AppTextStyle.mediumSizeText,
                  ),
                ],
              ),

              Obx(
                () => Text(
                  controller.loadingText.value,
                  style: AppTextStyle.secondaryStyle,
                ),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
