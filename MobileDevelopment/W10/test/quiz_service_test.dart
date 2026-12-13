import 'package:flutter_test/flutter_test.dart';
import 'package:w9_practice/service/quiz_service.dart';

void main() {
  test('score counts right answers and reset clears them', () {
    QuizService service = QuizService();

    // Answer Q1 right (A1) and Q2 wrong (A4 instead of A5).
    service.setPlayerAnswer('Q1', 'A1');
    service.setPlayerAnswer('Q2', 'A4');

    expect(service.getScore(), 1);

    // Answering again replaces the old answer instead of adding one.
    service.setPlayerAnswer('Q2', 'A5');
    expect(service.getScore(), 2);

    service.resetAnswers();
    expect(service.getScore(), 0);
  });
}
