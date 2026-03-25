import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../presentation/widgets/custom_button.dart';
import '../../../presentation/widgets/custom_textfield.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        child: Column(
          children: const [
            CustomTextField(label: 'Full Name'),
            SizedBox(height: 12),
            CustomTextField(label: 'Email'),
            SizedBox(height: 12),
            CustomTextField(label: 'Password', obscureText: true),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        child: CustomButton(label: 'Sign Up', onPressed: null),
      ),
    );
  }
}
