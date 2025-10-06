import 'package:flutter/material.dart';
import 'package:anker_organiser/components/my_button.dart';
import 'package:anker_organiser/components/my_text_field.dart';
import 'package:anker_organiser/auth/auth_service.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;

  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  void register() async {
    final authService = AuthService();

    // if passwords match
    if (_passwordController.text == _passwordConfirmController.text) {
      try {
        await authService.signUpWithEmailPassword(
          _emailController.text,
          _passwordController.text,
        );
      } catch (e) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(title: Text(e.toString())),
          );
        }
      }
    }
    // else show error for passwords not matching
    else {
      showDialog(
        context: context,
        builder: (context) =>
            const AlertDialog(title: Text("Passwords do not match")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo
            Icon(
              Icons.anchor,
              size: 200,
              color: Theme.of(context).colorScheme.primary,
            ),

            const SizedBox(height: 50),

            Text(
              "Anker",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 40,
              ),
            ),
            const SizedBox(height: 20),
            // textfields
            MyTextField(hintText: "Email", controller: _emailController),
            const SizedBox(height: 10),
            MyTextField(
              hintText: "Password",
              controller: _passwordController,
              obscure: true,
            ),
            const SizedBox(height: 10),
            MyTextField(
              hintText: "Confirm password",
              controller: _passwordConfirmController,
              obscure: true,
            ),
            // login button
            const SizedBox(height: 25),
            // Call the state's register method
            MyButton(text: "Register", onTap: register),
            // register
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account?"),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text(
                    "Login now?",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}