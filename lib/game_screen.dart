import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tic_tak_tok/timer.dart';

import 'app_colors.dart';
import 'game_symbol.dart';

class GameScreen extends StatefulWidget {
  static const String routName = "game_screen";


  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  List<String> list = ["", "", "", "", "", "", "", "", ""];
  late StopwatchTimer timer;
  String displayTime = "00:00";
  int player1Score = 0;
  int player2Score = 0;
  bool canPlay = true ;

  String title = "Player 1’s Turn";

  @override
  void initState() {
    super.initState();

    timer = StopwatchTimer(
      onTick: (min, sec) {
        setState(() {
          displayTime =
              "${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
        });
      },
    );

    timer.start(); // شغل العداد مباشرة
  }

  @override
  void dispose() {
    timer.stop();
    super.dispose();
  }
   late  String player1Symbol;
   late  String player2Symbol;
  @override
  Widget build(BuildContext context) {
      player1Symbol = ModalRoute.of(context)!.settings.arguments as String;
      player2Symbol = (player1Symbol == "x") ? "o" : "x";
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.cyanColor, AppColors.blueColor],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: AppColors.wightColor,
                    borderRadius: BorderRadius.circular(44),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Player1 ($player1Symbol)",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            "Score: $player1Score ",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "Player2 ($player2Symbol)",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            "Score: $player2Score ",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 10),
                  // margin: EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.wightColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    displayTime,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(title
                  ,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: AppColors.wightColor,
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(39),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              GameSymbol(
                                symbol: list[0],
                                onTap: () => onButtonClick(0),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[1],
                                onTap: () => onButtonClick(1),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[2],
                                onTap: () => onButtonClick(2),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 1, thickness: 1.5, color: Colors.black),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              GameSymbol(
                                symbol: list[3],
                                onTap: () => onButtonClick(3),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[4],
                                onTap: () => onButtonClick(4),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[5],
                                onTap: () => onButtonClick(5),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 1, thickness: 1.5, color: Colors.black),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              GameSymbol(
                                symbol: list[6],
                                onTap: () => onButtonClick(6),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[7],
                                onTap: () => onButtonClick(7),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                              ),
                              GameSymbol(
                                symbol: list[8],
                                onTap: () => onButtonClick(8),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //player1 = x , player2 = o
  // 0 => x
  // 1 => o
  // 2 => x
  // 3 => o
  // 4 => x
  // 5 => o
  // 6 => x
  // 7 => o
  // 8 => x

  int counter = 0;

  void onButtonClick(int index) {
    if (list[index].isNotEmpty || !canPlay) {
      return;
    }

    if (counter % 2 == 0) {
      list[index] = player1Symbol;
      title= "Player 2’s Turn";
    } else {
      list[index] = player2Symbol;
      title= "Player 1’s Turn";

    }
    counter++;

    if (checkWinner("x") || checkWinner("o") || counter == 9) {
      canPlay = false ;
    }


    if (checkWinner(player1Symbol)) {
      //todo: x Win => score1++
      title = "Player 1's Win ";
      player1Score++;
      Future.delayed(Duration(seconds: 1), initlist);
    } else if (checkWinner(player2Symbol)) {
      //todo: o Win => score2++
      title = "Player 1's Win ";
      player2Score++;
      Future.delayed(Duration(seconds: 1), () {
        initlist();
      });
    } else if (counter == 9) {
      title = "Non of Player Win ";
      Future.delayed(Duration(seconds: 1), initlist);
    }
    setState(() {});
  }

  void initlist() {
    list = ["", "", "", "", "", "", "", "", ""];
    counter = 0;
    displayTime = "00:00";
    timer.stop();
    timer.start();
    canPlay = true ;
    title = "Player 1’s Turn";
    setState(() {});
  }

  bool checkWinner(String symbol) {
    for (int i = 0; i < 9; i += 3) {
      if (list[i] == symbol && list[i + 1] == symbol && list[i + 2] == symbol) {
        return true;
      }
    }
    for (int i = 0; i < 3; i++) {
      if (list[i] == symbol && list[i + 3] == symbol && list[i + 6] == symbol) {
        return true;
      }
    }
    if (list[0] == symbol && list[4] == symbol && list[8] == symbol) {
      return true;
    }
    if (list[2] == symbol && list[4] == symbol && list[6] == symbol) {
      return true;
    }
    return false;
  }
}
