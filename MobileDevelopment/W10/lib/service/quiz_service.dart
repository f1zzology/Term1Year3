import '../model/answer.dart';
import '../model/player_answer.dart';
import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  List<PlayerAnswer> playerAnswers = [];

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'Q1',
      title: 'Who is the best teacher?',
      possibleAnswers: [
        Answer(id: 'A1', text: 'ronan'),
        Answer(id: 'A2', text: 'hongly'),
        Answer(id: 'A3', text: 'leangsiv'),
      ],
      goodAnswer: 'A1',
    );

    Question q2 = const Question(
      id: 'Q2',
      title: 'Which color is the best?',
      possibleAnswers: [
        Answer(id: 'A4', text: 'blue'),
        Answer(id: 'A5', text: 'red'),
        Answer(id: 'A6', text: 'green'),
      ],
      goodAnswer: 'A5',
    );

    List<Question> myQuestions = [q1, q2];

    quiz = Quiz(title: 'Crazy Quizz', questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String choiceId) {
    playerAnswers.removeWhere(
      (answer) => answer.questionId == questionId,
    );

    playerAnswers.add(
      PlayerAnswer(
        questionId: questionId,
        choiceId: choiceId,
      ),
    );
  }

  int getScore() {
    int score = 0;

    for (int i = 0; i < quiz.questions.length; i++) {
      Question question = quiz.questions[i];

      for (int j = 0; j < playerAnswers.length; j++) {
        PlayerAnswer answer = playerAnswers[j];

        if (answer.questionId == question.id &&
            answer.choiceId == question.goodAnswer) {
          score++;
        }
      }
    }
    return score;
  }

  void resetAnswers() {
    playerAnswers.clear();
  }
}
