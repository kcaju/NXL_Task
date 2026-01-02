import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';
import 'package:nxl_task/app_utils/widgets/logout_dialog.dart';
import 'package:nxl_task/app_utils/widgets/welcome_text.dart';
import 'package:nxl_task/view/login_screen/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) {
        return LogoutDialog(
          onConfirm: () async {
            Navigator.pop(context);
            await _logout(context);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Home",
          style: TextStyle(color: ColorPalette.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: ColorPalette.white),
            onPressed: () => _showLogoutDialog(context),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/hi.png",
              height: 300,
            ),
            WelcomeText()
          ],
        ),
      ),
    );
  }
}
