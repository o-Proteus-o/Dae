import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PendingApprovalController extends GetxController
    with SingleGetTickerProviderMixin {
  late AnimationController animationController;
  late Animation<int> dotsAnimation;
  final loadingText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();
    dotsAnimation = IntTween(begin: 1, end: 3).animate(animationController)
      ..addListener(() {
        loadingText.value = "يرجى الإنتظار${"." * dotsAnimation.value}";
      });
    Future.delayed(Duration(seconds: 8), () {
      SystemNavigator.pop();
    });
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
