import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../auth/signup_screen.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_outlined_button.dart';
import '../../core/theme/app_text_styles.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 30),
                Image.asset('assets/images/screen1.png', height: 350),
                const SizedBox(height: 30),
                const Text(
                  'Welcome to our App',
                  style: AppTextStyles.titleSecondary,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour.',
                  style: AppTextStyles.bodyRegular,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                AppButton(
                  text: 'Sign Up',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                AppOutlinedButton(
                  text: 'Sign In',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
