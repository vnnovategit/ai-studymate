class QuizQuestion {
  final String title;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.title,
    required this.options,
    required this.correctIndex,
  });
}
