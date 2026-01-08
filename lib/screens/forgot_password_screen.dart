import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CardBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleText("Forgot Password?"),
              const SizedBox(height: 10),
              const Text("Let’s help reset it"),
              const SizedBox(height: 20),
              const CustomInput(hint: "E-mail"),
              const SizedBox(height: 20),
              CustomButton(
                text: "Send",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ResetPasswordScreen()),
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
