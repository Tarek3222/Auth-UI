import 'package:flutter/material.dart';

class CustomTextFormFiled extends StatelessWidget {
  const CustomTextFormFiled({
    super.key,
    required this.hintText,
    required this.icon,
  });
  final String hintText;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xff515151)),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
        fillColor: const Color(0xffF2F2F2),
        filled: true,
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Color(0xff515151),
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
