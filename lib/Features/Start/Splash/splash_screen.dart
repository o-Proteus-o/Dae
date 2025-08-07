import 'package:dae/Core/Controllers/splash_indicator_controller.dart';
import 'package:dae/Core/Controllers/splash_logo_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const splash = 'splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final IndicatorController controller = Get.put(IndicatorController());
  final SplashController splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Color(0XFF47A400),
          image: DecorationImage(
            image: AssetImage('assets/images/background2.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Obx(
            () => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(),
                SizedBox(height: 15),
                ScaleTransition(
                  scale: splashController.animation,
                  child: FadeTransition(
                    opacity: splashController.animation,
                    child: Image.asset('assets/logo/dae_logo.png', height: 500),
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: LinearProgressIndicator(
                    value: controller.progress.value / 100,
                    backgroundColor: Colors.black,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      controller.progress.value <= 100
                          ? Colors.white
                          : Colors.red,
                    ),
                    minHeight: 2,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  "Version 1.0.0",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                SizedBox(height: 15),
                Text(
                  "Copyright © 2025 Dae. All rights reserved.",
                  style: TextStyle(color: Colors.grey[700]),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
