import 'package:flutter/material.dart';
import 'package:linky_app/features/auth/sign_in/ui/sign_in_screen.dart';
import 'package:linky_app/features/auth/sign_up/ui/sign_up_screen.dart';
import 'package:linky_app/features/splash/ui/splash_screen.dart';

class LinkyApp extends StatelessWidget {
  const LinkyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        SignInScreen.id: (context) => const SignInScreen(),
        SignUpScreen.id: (context) => SignUpScreen(),
        SplashScreen.id: (context) => const SplashScreen(),
      },
      initialRoute: "/",
    );
  }
}
