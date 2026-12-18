import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/core/app_colors.dart';
import 'package:flutter_basics_c23/core/app_text_styles.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final Color buttonBackColor;
  final int flex;
  final Function onClick;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onClick,
    this.textStyle = AppTextStyles.lightBlueMedium24,
    this.flex = 1,
    this.buttonBackColor = AppColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    ElevatedButton(onPressed: (){}, child: Text(""),);



    return Expanded(
      flex: flex,
      child: InkWell(
        onTap: (){
          onClick(text);
        },
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 11, horizontal: 16),
          decoration: BoxDecoration(
            color: buttonBackColor,
            borderRadius: BorderRadius.circular(16)
          ),
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Center(child: Text(text, style: textStyle)),
        ),
      ),
    );
  }
}
