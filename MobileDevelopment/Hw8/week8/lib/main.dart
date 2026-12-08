import 'package:flutter/material.dart';
import 'package:week8/EXERCISE-1/ex_1_start.dart';
import 'package:week8/EXERCISE-2/main.dart';
import 'package:week8/EXERCISE-3/data/profile_data.dart';
import 'package:week8/EXERCISE-3/ui/screens/profile.dart';
import 'package:week8/EXERCISE-4/main.dart';

import 'EXERCISE-3/main.dart';

void main() => runApp(const Main());

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: ProfileApp(profile: ronanProfile,),
      home: TemperatureApp(),
    );
  }
}
