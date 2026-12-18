import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/screens/calculator/calculator_screen.dart';
import 'package:flutter_basics_c23/screens/home_screen/home_screen.dart';
import 'package:flutter_basics_c23/screens/login/login_screen.dart';
import 'package:flutter_basics_c23/screens/register/register_screen.dart';
import 'package:flutter_basics_c23/screens/xo/xo_screen.dart';
import 'package:flutter_basics_c23/screens/xo_picker/xo_picker_screen.dart';

var white16Bold = TextStyle(
  fontWeight: FontWeight.bold,
  color: Colors.white,
  fontSize: 16,
);

var blue = Color(0xff024383);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: XoPickerScreen.routeName,
      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        RegisterScreen.routeName: (_) => RegisterScreen(),
        HomeScreen.routeName: (_) => HomeScreen(),
        CalculatorScreen.routeName: (_) => CalculatorScreen(),
        XoScreen.routeName: (_) => XoScreen(),
        XoPickerScreen.routeName: (_) => XoPickerScreen(),
      },
    );
  }
}
//
// init: Create new empty repository
// commit: save changes with commit message
// branch: Create new version from the current code
// switch: Switches between branches
// merge: Merges two branches
// Conflicts: 2 branches editing same copy of code then tries to merge
// Push Pull Fetch
/// Empty commit