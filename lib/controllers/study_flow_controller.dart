import 'package:flutter/material.dart';

class StudyFlowController extends ChangeNotifier {
  int currentQuizIndex = 0;
  int correctAnswers = 0;
  int currentFlashcardIndex = 0;

  void answerQuestion(bool isCorrect) {
    if (isCorrect) {
      correctAnswers += 1;
    }
    currentQuizIndex += 1;
    notifyListeners();
  }

  void nextFlashcard(int totalCards) {
    if (totalCards == 0) return;
    currentFlashcardIndex = (currentFlashcardIndex + 1) % totalCards;
    notifyListeners();
  }
}
