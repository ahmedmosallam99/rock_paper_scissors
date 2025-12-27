import 'dart:math';

enum Move { rock , paper ,scissors}

Move gatRandomMove(){
  final moves =Move.values;
  return moves[Random().nextInt(moves.length)];
}
