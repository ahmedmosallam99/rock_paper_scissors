import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/Pages/handle_game.dart';

import 'game_screen.dart';

class ResultScreen extends StatelessWidget {
  static const String routeName = "/resultScreen";
  final String playerChoice ;
  final String computerChoice ;
  final int playerScore ;
  final int computerScore ;


  const ResultScreen({
    super.key,
    required this.playerChoice,
    required this.computerChoice,
    required this.playerScore,
    required this.computerScore,
});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFD0CEC9),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(
            "assets/images/rockpaperscissors.png",
            width: 600,
            height: 260,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Card(
                color: Color(0XFFC4C4C4),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                       "Results :\n"
                           "\n"
                           "You played :$playerChoice\n"
                       "Computer played :$computerChoice\n"
                       "\n"
                       "Player's score : $playerScore\n"
                       "Computer's score : $computerScore\n",
                    style: TextStyle(color: Color(0xff00A3FF), fontSize: 18,fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 120, right: 120, top: 150),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, GameScreen.routeName);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff00A3FF),
              ),
              child: Text(
                "PLAY AGAIN",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
