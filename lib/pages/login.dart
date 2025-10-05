import 'package:anker_organiser/components/my_button.dart';
import 'package:anker_organiser/components/my_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  LoginPage({super.key});

  // login method
  void login() {
  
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
            // login button
            const SizedBox(height: 25),
            MyButton(text: "Login", onTap: login,),
            // register
          ],
        ),
      ),
    );
  }
}
