import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CardBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleText("We Are Almost Done"),
              const SizedBox(height: 15),
              const Text(
                "UNCRC General Comment No.25 mandates that parental oversight "
                    "must transition into autonomy as children mature, ensuring "
                    "protection never violates their fundamental right to privacy.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              CustomButton(text: "Agree & Next", onTap: () {}),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
