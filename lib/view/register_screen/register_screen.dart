import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';
import 'package:nxl_task/app_utils/widgets/app_input_field.dart';
import 'package:nxl_task/app_utils/widgets/app_password_field.dart';
import 'package:nxl_task/app_utils/widgets/auth_button.dart';
import 'package:nxl_task/app_utils/widgets/custom_header.dart';
import 'package:nxl_task/contollers/register_controller.dart';
import 'package:nxl_task/view/login_screen/login_screen.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscure1 = true;
  bool _obscure2 = true;
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final registerObject = context.watch<RegisterController>();
    return Scaffold(
      backgroundColor: ColorPalette.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Top Section
                CustomHeader(
                    heading: "Register", subheading: "Create an Account"),

                const SizedBox(height: 40),

                // FULL NAME
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AppInputField(
                    label: "Name",
                    hint: "Name",
                    controller: _nameCtrl,
                    validator: (p0) {
                      if (p0 != null && p0.length >= 3) {
                        return null;
                      } else {
                        return "Enter Your Name";
                      }
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // EMAIL
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AppInputField(
                    label: "Email",
                    hint: "Email",
                    controller: _emailCtrl,
                    validator: (p0) {
                      if (p0 != null && p0.contains('@')) {
                        return null;
                      } else {
                        return "Enter Your Email";
                      }
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // PASSWORD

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
                          return "Password Length is Short";
                        }
                      },
                      obscure: _obscure1,
                      onToggle: () => setState(() => _obscure1 = !_obscure1),
                      controller: _passwordCtrl),
                ),

                const SizedBox(height: 18),

                // Confirm PASSWORD
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AppPasswordField(
                      label: "Confirm Password",
                      obscure: _obscure2,
                      validator: (p0) {
                        if (p0 != null &&
                            _confirmCtrl.text == _passwordCtrl.text) {
                          return null;
                        } else {
                          return "Password Doesn't Match";
                        }
                      },
                      onToggle: () => setState(() => _obscure2 = !_obscure2),
                      controller: _confirmCtrl),
                ),

                const SizedBox(height: 30),

                // REGISTER BUTTON
                AuthButton(
                  text: "Register",
                  isLoading: registerObject.isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      registerObject.onRegister(
                          email: _emailCtrl.text.trim(),
                          pass: _passwordCtrl.text.trim(),
                          context: context,
                          confirmPassword: _confirmCtrl.text.trim(),
                          name: _nameCtrl.text.trim());
                    }
                  },
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "I have account? ",
                      style: TextStyle(color: ColorPalette.white70),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ));
                      },
                      child: const Text(
                        "Log in",
                        style: TextStyle(
                            color: ColorPalette.pink,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
