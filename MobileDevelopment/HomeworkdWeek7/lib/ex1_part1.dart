import 'package:flutter/material.dart';
class Ex1Screen extends StatefulWidget {
  const Ex1Screen({super.key});

  @override
  State<Ex1Screen> createState() => _Ex1ScreenState();
}

class _Ex1ScreenState extends State<Ex1Screen> {
  bool selected = false;
  String get label => selected ? 'Selected' : 'Not selected';
  Color get textColor => selected ? Colors.white : Colors.black;
  Color get backgroundColor =>
      selected ? Colors.blue.shade500 : Colors.blue.shade50;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom buttons')),
        body: Center(
          child: SizedBox(
            width: 400,
            height: 100,
            child: ElevatedButton(
              onPressed: () => setState(() => selected = !selected),
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor,
                foregroundColor: textColor,
              ),
              child: Text(label),
            ),
          ),
        ),
      );
}
