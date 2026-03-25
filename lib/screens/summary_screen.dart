import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final points = [
      'AI grouped your lecture notes into concept clusters so revision starts from the highest-yield topics.',
      'Important terms were pulled into a quick-glance block for last-minute review before class tests.',
      'The generated summary prioritizes exam language and short, scannable explanations over dense paragraphs.',
    ];
    final keyTerms = ['DNA Replication', 'Mitosis', 'Checkpoint Proteins', 'Mutation Repair'];

    return Scaffold(
      appBar: AppBar(title: const Text('AI Summary')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFE7F9F5),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Biology Unit 4', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF0F766E))),
                SizedBox(height: 8),
                Text('Cell division and DNA repair summary', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                SizedBox(height: 10),
                Text('Condensed from 12 pages of notes into a revision-ready brief.'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final point in points)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(point),
            ),
          const SizedBox(height: 10),
          const Text('Key Terms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final term in keyTerms)
                Chip(
                  label: Text(term),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFD1D5DB)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
