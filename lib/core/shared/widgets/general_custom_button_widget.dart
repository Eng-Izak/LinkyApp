import 'package:flutter/material.dart';

class GeneralCustomButtonWidget extends StatelessWidget {
  const GeneralCustomButtonWidget({
    super.key,
    required this.onTap,
    required this.width,
    required this.hight,
    required this.txt,
    required this.buttonColor,
    required this.icon,
    required this.borderRadius,
    required this.inColor,
  });
  final void Function()? onTap;
  final double width;
  final double hight;
  final String txt;
  final Color buttonColor;
  final Color inColor;
  final IconData? icon;
  final double borderRadius;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: hight * .5),
        padding: .symmetric(horizontal: width * .07, vertical: width * .02),
        width: width,
        height: hight,
        decoration: BoxDecoration(
          color: buttonColor,

          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            Icon(icon, color: inColor, size: 20),
            Text(
              txt,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: inColor,
                fontFamily: 'Stick No Bills ExtraLight',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
