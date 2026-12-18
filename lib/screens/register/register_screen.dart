import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  static const routeName = "Register";
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: () {
          Navigator.pop(context);
        }, child: Text("Back to login")),
      ),
    );
  }
}
