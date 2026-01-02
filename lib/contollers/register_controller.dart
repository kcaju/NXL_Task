import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';
import 'package:nxl_task/view/home_screen/home_screen.dart';

class RegisterController with ChangeNotifier {
  bool isLoading = false;
  onRegister(
      {required String email,
      required String pass,
      required String name,
      required String confirmPassword,
      required BuildContext context}) async {
    isLoading = true;
    notifyListeners();
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: pass);
      //to homescreen
      if (credential.user?.uid != null) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: ColorPalette.green,
            content: Text(
              "Registered Succesfully!!",
              style: TextStyle(
                  color: ColorPalette.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            )));
      }
    } on FirebaseAuthException catch (e) {
      String message = "Registration failed";

      switch (e.code) {
        case 'weak-password':
          message = "Password should be at least 6 characters";
          break;
        case 'email-already-in-use':
          message = "An account already exists for this email";
          break;
        case 'invalid-email':
          message = "Invalid email address";
          break;
        case 'operation-not-allowed':
          message = "Email/password sign up is disabled";
          break;
        default:
          message = e.message ?? "Something went wrong";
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
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: ColorPalette.red,
          content: Text(
            "Unexpected error occurred",
            style: TextStyle(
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
