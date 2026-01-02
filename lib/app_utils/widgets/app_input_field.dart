import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';

class AppInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const AppInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      style: const TextStyle(color: ColorPalette.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: ColorPalette.white),
        hintText: hint,
        hintStyle: const TextStyle(color: ColorPalette.grey),
        filled: true,
        fillColor: ColorPalette.blue1,
        errorStyle: const TextStyle(color: ColorPalette.red),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
