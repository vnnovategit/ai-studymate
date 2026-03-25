import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> products = const [];

  void loadProducts() {
    products = const [
      Product(
        id: '1',
        title: 'Lecture Capture to Smart Summary',
        description: 'Transforms messy class notes into concise revision points with key terms and action items.',
      ),
      Product(
        id: '2',
        title: 'Adaptive Quiz Builder',
        description: 'Generates recall, concept, and exam-style questions based on the imported subject.',
      ),
      Product(
        id: '3',
        title: 'Spaced Flashcard Review',
        description: 'Creates revision cards grouped by topic difficulty and revision priority.',
      ),
    ];
  }
}
