import 'package:flutter/material.dart';
import 'package:linky_app/core/shared/widgets/general_custom_button_widget.dart';
import 'package:linky_app/core/theming/theming_colors.dart';

class SocialMediaLogInWidget extends StatelessWidget {
  const SocialMediaLogInWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceEvenly,
      children: [
        GeneralCustomButtonWidget(
          onTap: () {},
          width: 150,
          hight: 50,
          txt: "آبل",
          buttonColor: ThemingColors.background,
          icon: Icons.apple,
          borderRadius: 14,
          inColor: ThemingColors.onSurface,
        ),
        GeneralCustomButtonWidget(
          onTap: () {},
          width: 150,
          hight: 50,
          txt: "جوجل",
          buttonColor: ThemingColors.background,
          icon: Icons.g_mobiledata_rounded,
          borderRadius: 14,
          inColor: ThemingColors.onSurface,
        ),
      ],
    );
  }
}
