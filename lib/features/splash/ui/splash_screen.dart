import 'package:flutter/material.dart';
import 'package:linky_app/core/theming/theming_colors.dart';
import 'package:linky_app/features/auth/sign_in/ui/sign_in_screen.dart';
import 'package:linky_app/core/shared/widgets/general_custom_button_widget.dart';
import 'package:linky_app/features/splash/ui/widgets/splash_screen_logo_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemingColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Spacer(flex: 3),
            SplashScreenLogoWidget(),
            Spacer(flex: 1),
            Text(
              "Linky",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ThemingColors.primary,
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Text(
              "لينكى",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ThemingColors.tertiary,
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Spacer(flex: 2),
            Text(
              "تواصل بكل لغات العالم فى مساحة هادىة",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ThemingColors.secondary.withAlpha(80),
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Text(
              "--------- * ---------",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ThemingColors.secondary.withAlpha(80),
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Spacer(flex: 2),
            GeneralCustomButtonWidget(
              width: 350,
              hight: 70,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignInScreen()),
              ),
              txt: "ابدء المحادثة",
              buttonColor: ThemingColors.primary,
              icon: Icons.arrow_back,
              borderRadius: 35,
              inColor: ThemingColors.background,
            ),
            Text(
              "اصدار تجريبى - 2024  © Linky All rights reserved",
              style: TextStyle(color: ThemingColors.primary.withAlpha(200)),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
