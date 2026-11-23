import 'package:ex1/ex4.dart';
import 'package:ex1/ex_2_step_3_start.dart';
import 'package:ex1/ex_3_start.dart';
import 'package:flutter/material.dart';

void main() => runApp(const Week7App());

class Week7App extends StatelessWidget {
  const Week7App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Week 7',
        home: const Ex3Screen(),
      );
}
