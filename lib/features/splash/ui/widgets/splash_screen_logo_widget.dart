import 'package:flutter/material.dart';
import 'package:linky_app/core/theming/theming_colors.dart';

class SplashScreenLogoWidget extends StatelessWidget {
  const SplashScreenLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .center,
      children: [
        Transform.rotate(
          angle: 0.2,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: ThemingColors.primary.withAlpha(15),
              borderRadius: BorderRadius.circular(50),
            ),

            child: const Icon(
              Icons.link,
              color: ThemingColors.onPrimary,
              size: 50,
            ),
          ),
        ),
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            color: ThemingColors.onPrimary,
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        Positioned(
          top: 30,
          left: 50,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.messenger, color: ThemingColors.primary, size: 70),
            ],
          ),
        ),
        Positioned(
          top: 60,
          left: 30,
          child: Icon(
            Icons.messenger,
            color: ThemingColors.tertiary.withAlpha(180),
            size: 55,
          ),
        ),
      ],
    );
  }
}
