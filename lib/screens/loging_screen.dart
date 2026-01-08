import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CardBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleText("SIGN IN"),
              const SizedBox(height: 20),
              const CustomInput(hint: "Username"),
              const SizedBox(height: 15),
              const CustomInput(hint: "Password", isPassword: true),
              const SizedBox(height: 20),
              CustomButton(text: "Sign in", onTap: () {}),
              const SizedBox(height: 15),
              const Text("Or Sign In With"),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SocialButton(text: "Apple", icon: Icons.apple),
                  SizedBox(width: 10),
                  SocialButton(text: "Google", icon: Icons.g_mobiledata),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                ),
                child: const Text(
                  "Forgot Password!",
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                ),
                child: const Text("Create account"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
