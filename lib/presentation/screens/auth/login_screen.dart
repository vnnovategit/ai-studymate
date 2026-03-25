import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../presentation/widgets/custom_button.dart';
import '../../../presentation/widgets/custom_textfield.dart';
import '../../../routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomTextField(label: 'Email'),
            const SizedBox(height: 12),
            const CustomTextField(label: 'Password', obscureText: true),
            const SizedBox(height: 20),
            CustomButton(
              label: 'Login',
              onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
            ),
          ],
        ),
      ),
    );
  }
}
