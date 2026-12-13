import 'package:material_ui/material_ui.dart';
import 'package:w9_practice/model/answer.dart';
import 'package:w9_practice/model/question.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({
    super.key,
    required this.onAnswerSelected,
    required this.question,
  });

  final ValueChanged<String> onAnswerSelected;
  final Question question;

  @override
  Widget build(BuildContext context) {
        List<Widget> answerButtons = [];
    for (int i = 0; i < question.possibleAnswers.length; i++) {
      Answer answer = question.possibleAnswers[i];

       answerButtons.add(
        QuestionButton(
        answer.text,
        onTap: () {
        onAnswerSelected(answer.id);
    },
  ),
);
    }

    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question title
          Align(
            child: Text(
              question.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30),

         ...answerButtons,
        ],
      ),
    );
  }
}

class QuestionButton extends StatelessWidget {
  const QuestionButton(this.title, {super.key, required this.onTap});

  final String title;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          backgroundColor: Colors.blue[300],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
