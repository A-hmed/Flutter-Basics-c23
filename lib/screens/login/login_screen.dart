import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  static const routeName = "Login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, "home");
              },
              child: Text("To home"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "register");
              },
              child: Text("To Register"),
            ),
          ],
        ),
      ),
    );
  }
}
