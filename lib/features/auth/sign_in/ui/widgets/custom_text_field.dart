import 'package:flutter/material.dart';
import 'package:linky_app/core/theming/theming_colors.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.suffixIcon,
    this.onChange,
  });
  final String hint;
  final IconData icon;
  final bool isPassword = false;
  final IconData? suffixIcon;
  void Function(String)? onChange;
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChange,
      obscureText: isPassword,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: Colors.grey)
            : null,
        suffixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: kTertiary.withAlpha(125),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
