import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/Pages/game_screen.dart';
import 'package:rock_paper_scissors/Pages/intro_screen.dart';
import 'package:rock_paper_scissors/Pages/result_screen.dart';

void main(){
  runApp(Game());
}

class Game extends StatelessWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        IntroScreen.routeName :(context) =>IntroScreen(),
        GameScreen.routeName :(context) =>GameScreen(),
        ResultScreen.routeName :(context) =>ResultScreen(playerChoice :"rock" , computerChoice: "scissors", playerScore: 0, computerScore: 2)
      },
      initialRoute: IntroScreen.routeName,
    );
  }
}

