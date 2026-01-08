import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CardBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleText("Reset Password"),
              const SizedBox(height: 20),
              const CustomInput(hint: "New password", isPassword: true),
              const SizedBox(height: 10),
              const CustomInput(hint: "Confirm", isPassword: true),
              const SizedBox(height: 20),
              CustomButton(text: "Reset", onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
