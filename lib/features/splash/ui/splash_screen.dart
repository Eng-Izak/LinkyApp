import 'package:flutter/material.dart';
import 'package:linky_app/core/theming/theming_colors.dart';
import 'package:linky_app/core/shared/widgets/general_custom_button_widget.dart';
import 'package:linky_app/features/splash/ui/widgets/splash_screen_logo_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  static String id = "/";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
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
                color: kPrimary,
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Text(
              "لينكى",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kTertiary,
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Spacer(flex: 2),
            Text(
              "تواصل بكل لغات العالم فى مساحة هادىة",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kSecondary.withAlpha(80),
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Text(
              "--------- * ---------",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kSecondary.withAlpha(80),
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
            Spacer(flex: 2),
            GeneralCustomButtonWidget(
              width: 350,
              hight: 70,
              onTap: () => Navigator.pushNamed(context, "/signIn"),
              txt: "ابدء المحادثة",
              buttonColor: kPrimary,
              icon: Icons.arrow_back,
              borderRadius: 35,
              inColor: kBackground,
            ),
            Text(
              "اصدار تجريبى - 2024  © Linky All rights reserved",
              style: TextStyle(color: kPrimary.withAlpha(200)),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
