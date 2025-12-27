import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/Pages/game_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});
  static const String routeName = "/introScreen";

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
                    "Rules :\n"
                        "\n"
                    "choose a move \n"
                    "Rock,Paper or scissors\n"
                        "\n"
                    "the computer will also pick a move\n"
                    "and then we will compare and find the\n winner!\n"
                        "\n"
                    "Rock beats scissors\n"
                    "Scissors beats paper\n"
                    "Paper beats rock\n",
                    style: TextStyle(color: Color(0xff00A3FF), fontSize: 18,fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 120, right: 120, top: 110),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, GameScreen.routeName);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff00A3FF),
              ),
              child: Text(
                "NEW GAME",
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
