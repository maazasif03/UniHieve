import 'package:flutter/material.dart';
import '../../../../core/utils/extensions.dart';

class AuthTextField extends StatelessWidget {
  final String hintText;
  final bool isPassword;
  final TextEditingController controller;

  const AuthTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.h(56),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: TextStyle(
          color: Colors.white,
          fontSize: context.sp(15),
        ),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: context.sp(15),
          ),
          filled: true,
          fillColor: Colors.white.withOpacity(0.2),
          hoverColor: Colors.white.withOpacity(0.3), // Hover effect
          contentPadding: EdgeInsets.symmetric(horizontal: context.w(20), vertical: 0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(context.r(16)),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.5),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(context.r(16)),
            borderSide: const BorderSide(
              color: Colors.white, // Brighter/thicker border when selected
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
