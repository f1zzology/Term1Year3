
import 'package:w9_practice/model/answer.dart';

class Question {
  final String id;
  final String title;
  final List<Answer> possibleAnswers;
  final String goodAnswer;

  const Question({
    required this.id,
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswer,
  });
}
