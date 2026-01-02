import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';

class AppPasswordField extends StatelessWidget {
  final String label;
  final bool obscure;
  final VoidCallback onToggle;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const AppPasswordField({
    super.key,
    required this.label,
    required this.obscure,
    required this.onToggle,
    required this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscure,
      style: const TextStyle(color: ColorPalette.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: ColorPalette.white),
        filled: true,
        fillColor: const Color(0xff1C1F2E),
        errorStyle: const TextStyle(color: ColorPalette.red),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: ColorPalette.grey,
          ),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
