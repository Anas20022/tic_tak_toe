import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tic_tak_tok/player_symbol.dart';

import 'app_colors.dart';
import 'game_screen.dart';

class PlayerScreen extends StatelessWidget {
  static const String routName = "player_screen" ;

  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin:Alignment.topCenter ,
              end:Alignment.bottomCenter ,
              colors: [
                AppColors.cyanColor,
                AppColors.blueColor,
          ])
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: Stack(
                children: [
                  SvgPicture.asset("assets/image/xo.svg", width: double.infinity),
                  Align(
                    alignment: Alignment.center,
                    heightFactor: 15,
                    child: Text(
                      "Tic-Tak-Toe",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Column(
                  children: [
                    Text(
                      "Pick who goes first?",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        spacing: 18,
                        children: [

                          PlayerSymbol(symbol: "x",onTap: (){
                            Navigator.of(context).pushNamed(GameScreen.routName,arguments:"x" );

                          },),
                          PlayerSymbol(symbol: "o",onTap: (){
                            Navigator.of(context).pushNamed(GameScreen.routName,arguments: "o");

                          },),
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
    );
  }
}


