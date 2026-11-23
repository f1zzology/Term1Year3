import 'package:flutter/material.dart';

import 'dart:math';

const String diceImage1 = 'assets/dices/dice-1.png';
const String diceImage2 = 'assets/dices/dice-2.png';
const String diceImage3 = 'assets/dices/dice-3.png';
const String diceImage4 = 'assets/dices/dice-4.png';
const String diceImage5 = 'assets/dices/dice-5.png';
const String diceImage6 = 'assets/dices/dice-6.png';

String activeDiceImage = diceImage2;

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  void rollDice() {
    setState(() {
      final randomNumber = Random().nextInt(6) + 1;
      activeDiceImage = "assets/dices/dice-$randomNumber.png";
    });
    //  Display the dice 4 !
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(activeDiceImage, width: 200),
        const SizedBox(height: 20),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 28),
          ),
          child: const Text('Roll Dice'),
        ),
      ],
    );
  }
}

void main() => runApp(
  const MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(child: DiceRoller()),
    ),
  ),
);
