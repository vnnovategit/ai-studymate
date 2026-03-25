import 'package:flutter/material.dart';

import '../controllers/study_flow_controller.dart';
import '../models/quiz_question.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final controller = StudyFlowController();

  final questions = const [
    QuizQuestion(
      title: 'What is mitosis mainly used for?',
      options: ['Repair and identical growth', 'Creating gametes', 'Energy transfer', 'DNA deletion'],
      correctIndex: 0,
    ),
    QuizQuestion(
      title: 'Which force opposes motion through air?',
      options: ['Gravity', 'Air resistance', 'Magnetism', 'Nuclear force'],
      correctIndex: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isFinished = controller.currentQuizIndex >= questions.length;
    final question = isFinished ? null : questions[controller.currentQuizIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Generator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: isFinished
            ? Center(
                child: Text(
                  'Completed with ${controller.correctAnswers}/${questions.length} correct answers.',
                  textAlign: TextAlign.center,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Question ${controller.currentQuizIndex + 1}',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 16),
                  Text(question!.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 20),
                  for (var i = 0; i < question.options.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            controller.answerQuestion(i == question.correctIndex);
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(question.options[i]),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
