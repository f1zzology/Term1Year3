import 'package:flutter/material.dart';

class Ex1Screen extends StatelessWidget {    
  const Ex1Screen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom buttons')),
        body: Center(
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(),
              CustomButton(),
              CustomButton(),
              CustomButton(),
            ],
          ),
        ),
      );
}
class CustomButton extends StatefulWidget {
  const CustomButton({super.key});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool selected = false;
  String get label => selected ? 'Selected' : 'Not selected';
  Color get textColor => selected ? Colors.white : Colors.black;
  Color get backgroundColor =>selected ? Colors.blue.shade500 : Colors.blue.shade50;
  @override
  Widget build(BuildContext context) => SizedBox(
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
      );
}
