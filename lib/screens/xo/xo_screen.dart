import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/core/app_colors.dart';
import 'package:flutter_basics_c23/core/app_text_styles.dart';
import 'package:flutter_basics_c23/screens/xo/xo_button.dart';

class XoScreen extends StatefulWidget {
  static const routeName = "xo";

  XoScreen({super.key});

  @override
  State<XoScreen> createState() => _XoScreenState();
}

class _XoScreenState extends State<XoScreen> {
  List<String> board = ["", "", "", "", "", "", "", "", ""];
  String firstPlayer = "";
  String secondPlayer = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    firstPlayer = ModalRoute.of(context)!.settings.arguments as String;
    secondPlayer = firstPlayer == "o" ? "x" : "o";
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [XOColors.lightBlue, XOColors.blue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [buildTimer(), buildPlayerTurn(), buildGameBoard()],
          ),
        ),
      ),
    );
  }

  late Timer timer;

  Widget buildTimer() {
    int seconds = timer.tick;
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      padding: EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(44),
      ),
      child: Text(
        "${minutes < 10 ? "0$minutes" : minutes}:${remainingSeconds < 10 ? "0$remainingSeconds" : remainingSeconds}",
        style: AppTextStyles.blackSemiBold32,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget buildPlayerTurn() {
    return Text(
      "Player ${counter % 2 == 0 ? "1" : "2"} turn",
      style: AppTextStyles.whiteBold36,
      textAlign: TextAlign.center,
    );
  }

  Widget buildGameBoard() {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        XoButton(
                          symbol: board[0],
                          onClick: onPlayerClick,
                          index: 0,
                        ),
                        XoButton(
                          symbol: board[1],
                          onClick: onPlayerClick,
                          index: 1,
                        ),
                        XoButton(
                          symbol: board[2],
                          onClick: onPlayerClick,
                          index: 2,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        XoButton(
                          symbol: board[3],
                          onClick: onPlayerClick,
                          index: 3,
                        ),
                        XoButton(
                          symbol: board[4],
                          onClick: onPlayerClick,
                          index: 4,
                        ),
                        XoButton(
                          symbol: board[5],
                          onClick: onPlayerClick,
                          index: 5,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        XoButton(
                          symbol: board[6],
                          onClick: onPlayerClick,
                          index: 6,
                        ),
                        XoButton(
                          symbol: board[7],
                          onClick: onPlayerClick,
                          index: 7,
                        ),
                        XoButton(
                          symbol: board[8],
                          onClick: onPlayerClick,
                          index: 8,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Divider(
                  thickness: 1,
                  color: XOColors.black,
                  indent: 16,
                  endIndent: 16,
                ),
                Divider(
                  thickness: 1,
                  color: XOColors.black,
                  indent: 16,
                  endIndent: 16,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                VerticalDivider(
                  thickness: 1,
                  color: XOColors.black,
                  indent: 16,
                  endIndent: 16,
                ),
                VerticalDivider(
                  thickness: 1,
                  color: XOColors.black,
                  indent: 16,
                  endIndent: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  int counter = 0;

  void onPlayerClick(int index) {
    if (board[index].isNotEmpty) return;
    board[index] = counter % 2 == 0 ? firstPlayer : secondPlayer;

    if (checkWinner(board[index])) {
      resetBoard();
      return;
    }

    if (counter == 8) {
      resetBoard();
      return;
    }

    counter++;
    setState(() {});
  }

  bool checkWinner(String symbol) {
    ///Rows
    if (board[0] == symbol && board[1] == symbol && board[2] == symbol) {
      return true;
    }
    if (board[3] == symbol && board[4] == symbol && board[5] == symbol) {
      return true;
    }
    if (board[6] == symbol && board[7] == symbol && board[6] == symbol) {
      return true;
    }

    ///Columns
    if (board[0] == symbol && board[3] == symbol && board[6] == symbol) {
      return true;
    }
    if (board[1] == symbol && board[4] == symbol && board[7] == symbol) {
      return true;
    }
    if (board[2] == symbol && board[5] == symbol && board[8] == symbol) {
      return true;
    }

    ///Diagonals
    if (board[0] == symbol && board[4] == symbol && board[8] == symbol) {
      return true;
    }
    if (board[2] == symbol && board[4] == symbol && board[6] == symbol) {
      return true;
    }
    return false;
  }

  void resetBoard() {
    Future.delayed(Duration(seconds: 1), () {
      board = ["", "", "", "", "", "", "", "", ""];
      counter = 0;
      timer.cancel();
      timer = Timer.periodic(Duration(seconds: 1), (_) {
        setState(() {});
      });
      setState(() {});
    });
  }
}
