import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';
import 'onboarding_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CardBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleText("REGISTRATION"),
              const SizedBox(height: 20),
              const CustomInput(hint: "First name"),
              const SizedBox(height: 10),
              const CustomInput(hint: "Last name"),
              const SizedBox(height: 10),
              const CustomInput(hint: "E-mail"),
              const SizedBox(height: 10),
              const CustomInput(hint: "Scan-ID code"),
              const SizedBox(height: 20),
              CustomButton(
                text: "Next",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
