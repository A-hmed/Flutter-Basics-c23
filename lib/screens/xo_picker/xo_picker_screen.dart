import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/core/app_colors.dart';
import 'package:flutter_basics_c23/core/app_text_styles.dart';
import 'package:flutter_basics_c23/screens/xo/xo_screen.dart';

class XoPickerScreen extends StatelessWidget {
  static const routeName = "Picker";

  const XoPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [XOColors.lightBlue, XOColors.blue]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/xo_pattern.png"),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Center(
                  child: Text(
                    "Tic-Tac-Toe",
                    style: AppTextStyles.whiteMedium48,
                  ),
                ),
              ),
            ),
            Text("Pick who goes first? ", style: AppTextStyles.whiteBold36),
            Container(
              margin: EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  SizedBox(width: 20),
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, XoScreen.routeName, arguments: "x");
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Center(
                          child: Text(
                            "X",
                            style: TextStyle(fontSize: 60, color: Colors.red),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, XoScreen.routeName, arguments: "o");
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Center(
                          child: Text(
                            "O",
                            style: TextStyle(fontSize: 60, color: Colors.green),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
