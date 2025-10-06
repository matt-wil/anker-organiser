import 'package:flutter/material.dart';
import 'package:anker_organiser/components/my_button.dart';
import 'package:anker_organiser/components/my_text_field.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmController = TextEditingController();

  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  void register() {}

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

            SizedBox(height: 50),

            Text(
              "Anker",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 40,
              ),
            ),
            SizedBox(height: 20),
            // textfields
            MyTextField(hintText: "Email", controller: _emailController),
            SizedBox(height: 10),
            MyTextField(
              hintText: "Password",
              controller: _passwordController,
              obscure: true,
            ),
                        SizedBox(height: 10),
            MyTextField(
              hintText: "Confirm password",
              controller: _passwordConfirmController,
              obscure: true,
            ),
            // login button
            const SizedBox(height: 25),
            MyButton(text: "Register", onTap: register),
            // register
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?"),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: onTap,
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
