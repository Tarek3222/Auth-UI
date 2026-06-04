import 'package:auth_ui_app/widgets/home_body.dart';
import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset("assets/images/rect2.png"),
                Positioned(
                  child: Image.asset(
                    "assets/images/rect1.png",
                    width: 230,
                    height: 160,
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
            const Expanded(child: SingleChildScrollView(child: HomeBody())),
          ],
        ),
      ),
    );
  }
}
