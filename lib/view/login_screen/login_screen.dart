import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';
import 'package:nxl_task/app_utils/widgets/app_input_field.dart';
import 'package:nxl_task/app_utils/widgets/app_password_field.dart';
import 'package:nxl_task/app_utils/widgets/auth_button.dart';
import 'package:nxl_task/app_utils/widgets/custom_header.dart';
import 'package:nxl_task/contollers/login_controller.dart';
import 'package:nxl_task/view/register_screen/register_screen.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final loginObject = context.watch<LoginController>();
    return Scaffold(
      backgroundColor: ColorPalette.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Top Section
                CustomHeader(
                    heading: "Login to your \nAccount",
                    subheading: "Sign in to Account"),

                const SizedBox(height: 40),

                // Email Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AppInputField(
                    label: "Email",
                    hint: "Email",
                    controller: _emailCtrl,
                    validator: (p0) {
                      if (p0 != null && p0.contains('@')) {
                        return null;
                      } else if (p0!.isEmpty) {
                        return "Enter Email";
                      } else {
                        return "Invalid Email";
                      }
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // Password Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AppPasswordField(
                      label: "Password",
                      validator: (p0) {
                        if (p0 != null && p0.length >= 6) {
                          return null;
                        } else if (p0!.isEmpty) {
                          return "Enter Password";
                        } else {
                          return "Invalid Password";
                        }
                      },
                      obscure: _obscure,
                      onToggle: () => setState(() => _obscure = !_obscure),
                      controller: _passwordCtrl),
                ),

                const SizedBox(height: 8),

                // Forgot Password
                Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Forgot Password",
                      style: TextStyle(color: ColorPalette.pink),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Login Button
                AuthButton(
                  text: "Login",
                  isLoading: loginObject.isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      loginObject.onLogin(
                        email: _emailCtrl.text.trim(),
                        pass: _passwordCtrl.text.trim(),
                        context: context,
                      );
                    }
                  },
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(color: ColorPalette.white70),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisterScreen(),
                            ));
                      },
                      child: const Text(
                        "Register",
                        style: TextStyle(
                            color: ColorPalette.pink,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
