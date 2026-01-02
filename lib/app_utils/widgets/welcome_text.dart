import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
        decoration: BoxDecoration(
          color: ColorPalette.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: ColorPalette.white.withOpacity(0.2),
          ),
        ),
        child: const Text(
          "Welcome 👋\nHappy New Year",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: ColorPalette.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
