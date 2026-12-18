import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/screens/calculator/calculator_button.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

class CalculatorScreen extends StatefulWidget {
  static const routeName = "calculator";

  CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 4,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text(result, style: AppTextStyles.whiteMedium48)],
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  CalculatorButton(
                                    text: "AC",
                                    buttonBackColor: AppColors.lightGrey,
                                    textStyle: AppTextStyles.white32,
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "7",
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "4",
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "1",
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  CalculatorButton(
                                    text: "C",
                                    buttonBackColor: AppColors.lightGrey,
                                    textStyle: AppTextStyles.white32,
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "8",
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "5",
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    text: "2",
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      CalculatorButton(
                        flex: 1,
                        text: "0",
                        onClick: onDigitClick,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      CalculatorButton(
                        text: "/",
                        buttonBackColor: AppColors.lightBlue,
                        textStyle: AppTextStyles.white32,
                        onClick: onOperatorClick,
                      ),
                      CalculatorButton(text: "9", onClick: onDigitClick),
                      CalculatorButton(text: "6", onClick: onDigitClick),
                      CalculatorButton(text: "3", onClick: onDigitClick),
                      CalculatorButton(text: ".", onClick: onDigitClick),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      CalculatorButton(
                        flex: 24,
                        text: "*",
                        buttonBackColor: AppColors.lightBlue,
                        textStyle: AppTextStyles.white32,
                        onClick: onOperatorClick,
                      ),
                      CalculatorButton(
                        text: "-",
                        flex: 24,
                        buttonBackColor: AppColors.lightBlue,
                        textStyle: AppTextStyles.white32,
                        onClick: onOperatorClick,
                      ),
                      CalculatorButton(
                        text: "+",
                        flex: 35,
                        buttonBackColor: AppColors.lightBlue,
                        textStyle: AppTextStyles.white32,
                        onClick: onOperatorClick,
                      ),
                      CalculatorButton(
                        text: "=",
                        flex: 35,
                        buttonBackColor: AppColors.darkBlue,
                        textStyle: AppTextStyles.white32,
                        onClick: onEqualClick,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void onEqualClick(String digit) {
    if(lhs.isEmpty || clickedOperator.isEmpty || result.isEmpty){
      return;
    }
   result = calculate(lhs, clickedOperator, result);
   lhs = "";
   clickedOperator = "";
   setState(() {});
  }

  void onDigitClick(String digit) {
    if(result.contains(".") && digit == '.'){
      return;
    }
    result += digit;
    setState(() {});
  }

  void onOperatorClick(String operator) {
    if (clickedOperator.isEmpty) {
      lhs = result;
      clickedOperator = operator;
    } else {
      lhs = calculate(lhs, clickedOperator, result);
      clickedOperator = operator;
    }
    result = "";
    setState(() {});
    print("lhs = ${lhs}, clickedOperator = ${clickedOperator}");
  }

  String lhs = "";
  String clickedOperator = "";
}

String calculate(String lhs, String operator, String rhs) {
  double n1 = double.parse(lhs);
  double n2 = double.parse(rhs);

  if (operator == "+") {
    return "${n1 + n2}";
  } else if (operator == "-") {
    return "${n1 - n2}";
  } else if (operator == "/") {
    return "${n1 / n2}";
  } else {
    return "${n1 * n2}";
  }
}