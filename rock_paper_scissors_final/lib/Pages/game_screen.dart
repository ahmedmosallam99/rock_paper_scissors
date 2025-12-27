import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/Pages/handle_game.dart';
import 'package:rock_paper_scissors/Pages/intro_screen.dart';
import 'package:rock_paper_scissors/Pages/result_screen.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});
  static const String routeName = "/gameScreen";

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
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "CHOOSE A MOVE",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      Move playerMove = Move.rock;
                      Move computerMove = gatRandomMove();

                      int playerScore = 0;
                      int computerScore = 0;

                      if (playerMove == computerMove) {

                      } else if ((playerMove == Move.rock &&
                              computerMove == Move.scissors) ||
                          (playerMove == Move.paper &&
                              computerMove == Move.rock) ||
                          (playerMove == Move.scissors &&
                              computerMove == Move.paper)) {
                        playerScore++;
                      } else {
                        computerScore++;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            playerChoice: playerMove.name,
                            computerChoice: computerMove.name,
                            playerScore: playerScore,
                            computerScore: computerScore,
                          ),
                        ),
                      );
                    },
                    child: Image.asset("assets/images/rock.png"),
                  ),
                  InkWell(
                    onTap: () {
                      Move playerMove = Move.paper;
                      Move computerMove = gatRandomMove();

                      int playerScore = 0;
                      int computerScore = 0;

                      if (playerMove == computerMove) {

                      } else if ((playerMove == Move.rock &&
                              computerMove == Move.scissors) ||
                          (playerMove == Move.paper &&
                              computerMove == Move.rock) ||
                          (playerMove == Move.scissors &&
                              computerMove == Move.paper)) {
                        playerScore++;
                      } else {
                        computerScore++;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            playerChoice: playerMove.name,
                            computerChoice: computerMove.name,
                            playerScore: playerScore,
                            computerScore: computerScore,
                          ),
                        ),
                      );
                    },
                    child: Image.asset("assets/images/paper.png"),
                  ),
                  InkWell(
                    onTap: () {
                      Move playerMove = Move.scissors;
                      Move computerMove = gatRandomMove();

                      int playerScore = 0;
                      int computerScore = 0;

                      if (playerMove == computerMove) {
                      } else if ((playerMove == Move.rock &&
                              computerMove == Move.scissors) ||
                          (playerMove == Move.paper &&
                              computerMove == Move.rock) ||
                          (playerMove == Move.scissors &&
                              computerMove == Move.paper)) {
                        playerScore++;
                      } else {
                        computerScore++;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            playerChoice: playerMove.name,
                            computerChoice: computerMove.name,
                            playerScore: playerScore,
                            computerScore: computerScore,
                          ),
                        ),
                      );
                    },
                    child: Image.asset("assets/images/scissors.png"),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 120, right: 120, top: 220),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, IntroScreen.routeName);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff00A3FF),
              ),
              child: Text(
                "RULES",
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
