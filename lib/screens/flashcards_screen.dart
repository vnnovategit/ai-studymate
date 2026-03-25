import 'package:flutter/material.dart';

import '../controllers/study_flow_controller.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  final controller = StudyFlowController();

  final cards = const [
    ['Photosynthesis', 'The process used by plants to convert light into energy.'],
    ['Kinetic Energy', 'Energy possessed by a body because of motion.'],
    ['Cold War', 'A prolonged geopolitical tension after World War II.'],
  ];

  @override
  Widget build(BuildContext context) {
    final card = cards[controller.currentFlashcardIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Card ${controller.currentFlashcardIndex + 1}/${cards.length}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(card[0], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  Text(card[1]),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  setState(() {
                    controller.nextFlashcard(cards.length);
                  });
                },
                child: const Text('Next Flashcard'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
