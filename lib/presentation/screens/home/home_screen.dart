import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../state/providers/product_provider.dart';
import '../../widgets/custom_button.dart';
import '../../../routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = ProductProvider()..loadProducts();
    final modules = const [
      ('Biology', 'Cell Division Sprint', '12 pages converted into summary + quiz'),
      ('Physics', 'Motion Formula Revision', '18 flashcards ready for tonight'),
      ('History', 'Cold War Essay Prep', 'Argument map and timelines generated'),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.dashboardTitle,
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 8),
                  Text(
                    AppStrings.dashboardSubtitle,
                    style: TextStyle(color: Colors.white, height: 1.45),
                  ),
                  SizedBox(height: 22),
                  Row(
                    children: [
                      _HeroMetric(value: '14h', label: 'Study time'),
                      SizedBox(width: 12),
                      _HeroMetric(value: '86%', label: 'Quiz accuracy'),
                      SizedBox(width: 12),
                      _HeroMetric(value: '42', label: 'Cards reviewed'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            const Text('Continue Studying', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            for (final module in modules)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD1FAE5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(module.$1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
                          const SizedBox(height: 4),
                          Text(module.$2, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
                          const SizedBox(height: 4),
                          Text(module.$3),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: AppSizes.sectionSpacing),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Summary',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.summary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Quiz',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.quiz),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            CustomButton(
              label: 'Flashcards',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.flashcards),
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            const Text('AI Learning Tools', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            for (final item in provider.products)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(item.description),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            CustomButton(label: 'Generate New Summary', onPressed: () => Navigator.pushNamed(context, AppRoutes.summary)),
          ],
        ),
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String value;
  final String label;

  const _HeroMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
