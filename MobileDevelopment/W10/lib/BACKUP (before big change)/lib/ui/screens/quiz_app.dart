// import 'package:flutter/material.dart';
// import 'package:w9_practice/ui/screens/questions/question_screen.dart';
// import 'package:w9_practice/ui/screens/result/result_screen.dart';

// import '../../service/quiz_service.dart';
// import '../theme/theme.dart';
// import 'welcome/welcome_screen.dart';

// class QuizApp extends StatefulWidget {
//   final QuizService quizService;

//   const QuizApp({super.key, required this.quizService});

//   @override
//   State<QuizApp> createState() => _QuizAppState();
// }

// class _QuizAppState extends State<QuizApp> {
//   int currentScreen = 0;
//   int currentQuestionIndex = 0;
//   void onStartPressed() {
//     // todo: Navigate to the question screen
//     setState(() {
//       currentScreen = 1;
//       currentQuestionIndex = 0;
//     });
//   }

//   void onAnswerSelected(String answer) {
//     // todo: Navigate to the next question
//     setState(() {
//       currentQuestionIndex++;
//       if (currentQuestionIndex >= widget.quizService.quiz.questions.length) {
//         currentScreen = 2;
//       }
//     });
//   }

//   void onReStartPressed() {
//     // todo: Navigate to the welcome screen
//     setState(() {
//       currentScreen = 0;
//       currentQuestionIndex = 0;
//     });
//   }
// @override
// Widget build(BuildContext context) {
//   Widget screen;

//   if (currentScreen == 0) {
//     screen = WelcomeScreen(
//       title: widget.quizService.quiz.title,
//       onStartPresssed: onStartPressed,
//     );
//   } else if (currentScreen == 1) {
//     screen = QuestionScreen(
//       question: widget.quizService.quiz.questions[currentQuestionIndex],
//       onAnswerSelected: onAnswerSelected,
//     );
//   } else {
//     screen = ResultScreen(
//       onReStartPressed: onReStartPressed,
//     );
//   }

//   return MaterialApp(
//     home: Scaffold(
//       backgroundColor: AppTheme.primaryColor,
//       body: Center(
//         child: screen,
//       ),
//     ),
//   );
// }

// }


