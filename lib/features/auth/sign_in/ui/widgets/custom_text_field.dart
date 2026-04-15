import 'package:flutter/material.dart';
import 'package:linky_app/core/theming/theming_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.suffixIcon,
  });
  final String hint;
  final IconData icon;
  final bool isPassword = false;
  final IconData? suffixIcon;
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isPassword,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: Colors.grey)
            : null,
        suffixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: ThemingColors.tertiary.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
