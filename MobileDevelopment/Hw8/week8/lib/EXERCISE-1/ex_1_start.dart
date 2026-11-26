import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];
List<Widget> getColors() {
  return colors.map((item) => Text(item)).toList();
}

class Ex1 extends StatelessWidget {
  const Ex1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            Label("Method 1: Loop in Array", bold: true),
            for (var i = 0; i < colors.length; i++)
              // TODO
              Text(colors[i]),
            Label("Method 2: Map", bold: true),
            // TODO
            ...colors.map((item) => Text(item)),

            Label("Method 23: Dedicated Function", bold: true),
            // TODO
            ...getColors(),

          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Ex1()));
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}
