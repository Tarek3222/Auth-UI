import 'package:auth_ui_app/views/sign_up_view.dart';
import 'package:auth_ui_app/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 15),
          SvgPicture.asset("assets/svgs/logo.svg", width: 180),
          const SizedBox(height: 15),
          const Text(
            "Welcome Back!",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const Text(
            "Log in to existing LOGO account",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 25),
          const CustomTextFormFiled(
            hintText: "Username",
            icon: Icons.person_2_outlined,
          ),
          const SizedBox(height: 15),
          const CustomTextFormFiled(
            hintText: "Password",
            icon: Icons.lock_outlined,
          ),
          const SizedBox(height: 4),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Forgot Password?",
              style: TextStyle(
                color: Color(0xff515151),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Image.asset("assets/images/login_btn.png", width: 200),
          const SizedBox(height: 10),
          const Text(
            "Or sign up using",
            style: TextStyle(
              color: Color(0xff282828),
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset("assets/svgs/facebook.svg"),
              const SizedBox(width: 20),
              SvgPicture.asset("assets/svgs/google.svg"),
              const SizedBox(width: 20),
              SvgPicture.asset("assets/svgs/apple.svg"),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Don’t have an account? ",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff515151),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpView()),
                  );
                },
                child: const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff515151),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
