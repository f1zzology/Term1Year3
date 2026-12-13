import 'package:flutter/widgets.dart';
import 'package:w9_practice/model/answer.dart';
import 'package:w9_practice/model/question.dart';

class QuestionResult extends StatelessWidget {
  const QuestionResult({super.key, required this.question, this.playerChoice});
  final Question question;
  final String? playerChoice;
  String textOf(String? id) {
    for (int i = 0; i < question.possibleAnswers.length; i++) {
      Answer answer = question.possibleAnswers[i];
      if (answer.id == id) {
        return answer.text;
      }
    }
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
