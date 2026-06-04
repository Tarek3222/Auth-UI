import 'package:auth_ui_app/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  "Let’s Get Started!",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const Text(
                  "Create an account on MNZL to get all features",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff515151),
                  ),
                ),
                const SizedBox(height: 20),
                const CustomTextFormFiled(
                  hintText: "First Name",
                  icon: Icons.person_2_outlined,
                ),
                const SizedBox(height: 15),
                const CustomTextFormFiled(
                  hintText: "Last Name",
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 15),
                const CustomTextFormFiled(
                  hintText: "User Name",
                  icon: Icons.lock_outlined,
                ),
                const SizedBox(height: 15),
                const CustomTextFormFiled(
                  hintText: "Email",
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 15),
                const CustomTextFormFiled(
                  hintText: "Password",
                  icon: Icons.lock_outlined,
                ),
                const SizedBox(height: 15),
                const CustomTextFormFiled(
                  hintText: "Confirm Password",
                  icon: Icons.lock_outlined,
                ),
                const SizedBox(height: 20),
                Image.asset("assets/images/sign_btn.png", width: 200),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff515151),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Login here",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff515151),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
