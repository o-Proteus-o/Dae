import 'dart:async';

import 'package:dae/Features/Auth/Presentation/SignIn/sign_in_screen.dart';
import 'package:get/get.dart';

class IndicatorController extends GetxController {
  // Observable variable for the progress value
  var progress = 0.0.obs;
  var isLoading = false.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startAutoProgress();
  }

  void startAutoProgress({int durationInSeconds = 2}) {
    if (isLoading.value) return;

    isLoading.value = true;
    progress.value = 0.0;

    const int updateInterval = 16;
    final int totalUpdates = (durationInSeconds * 1000) ~/ updateInterval;
    final double incrementPerUpdate = 100.0 / totalUpdates;

    int currentUpdate = 0;

    _timer = Timer.periodic(Duration(milliseconds: updateInterval), (timer) {
      currentUpdate++;
      progress.value = (incrementPerUpdate * currentUpdate).clamp(0.0, 100.0);

      if (progress.value >= 100.0) {
        timer.cancel();
        isLoading.value = false;

        Future.delayed(Duration(milliseconds: 500), () {
          Get.to(() => SignInScreen());
        });
      }
    });
  }

  void updateProgress(double value) {
    progress.value = value.clamp(0.0, 100.0);
  }

  void restart({int durationInSeconds = 2}) {
    _timer?.cancel();
    isLoading.value = false;
    startAutoProgress(durationInSeconds: durationInSeconds);
  }

  void stop() {
    _timer?.cancel();
    isLoading.value = false;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
