import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ex1/ex_1.dart';
import 'package:ex1/ex_2_step_3_start.dart';
import 'package:ex1/ex_3_start.dart';

void main() {
  testWidgets('ex 1 renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Ex1Screen()));
    expect(find.text('Not Selected'), findsOneWidget);
  });

  testWidgets('ex 2 renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Ex2Screen()));
    expect(find.text('Favorite cards'), findsOneWidget);
  });

  testWidgets('ex 3 renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Ex3Screen()));
    expect(find.text('Image viewer'), findsOneWidget);
  });
}
