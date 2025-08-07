import 'package:dae/Core/Services/get_it_locator.dart';
import 'package:dae/Features/Start/Splash/splash_screen.dart';
import 'package:dae/Routes/app_routes.dart';
import 'package:dae/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

void main() {
  setup();
  runApp(const Dae());
}

class Dae extends StatelessWidget {
  const Dae({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      locale: Locale("ar"),
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: onGenerateRoute,
      initialRoute: SplashScreen.splash,
    );
  }
}
