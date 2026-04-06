import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTextStyles.urbanist(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.headingDark,
          height: 1.25,
        ),
        decoration: AppInputDecoration.field(
          hintText: hintText,
          suffixIcon: suffixIcon,
        ),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,
    );
  }
}
