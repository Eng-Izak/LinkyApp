import 'package:flutter/material.dart';
import 'package:linky_app/features/splash/ui/splash_screen.dart';

class LinkyApp extends StatelessWidget {
  const LinkyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
