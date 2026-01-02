import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';
import 'package:nxl_task/view/home_screen/home_screen.dart';

class LoginController with ChangeNotifier {
  bool isLoading = false;
  onLogin(
      {required String email,
      required String pass,
      required BuildContext context}) async {
    isLoading = true;
    notifyListeners();
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass);
      //to homescreen
      if (credential.user?.uid != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: ColorPalette.green,
            content: Text(
              "Login Successfull!!",
              style: TextStyle(
                  color: ColorPalette.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            )));
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ));
      }
    } on FirebaseAuthException catch (e) {
      String message = "Invalid Credentials";

      if (e.code == 'user-not-found') {
        message = "No user found for this email";
      } else if (e.code == 'wrong-password') {
        message = "Incorrect password";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email format";
      } else if (e.code == 'user-disabled') {
        message = "This account has been disabled";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorPalette.red,
          content: Text(
            message,
            style: const TextStyle(
              color: ColorPalette.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    isLoading = false;
    notifyListeners();
  }
}
