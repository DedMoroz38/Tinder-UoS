import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final String text;
  final TextEditingController controller;
  final IconData icon;
  final String validator;
  final bool obscureText;
  final bool isEmail;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.icon,
    required this.text,
    required this.validator,
    required this.obscureText,
    required this.isEmail,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: Colors.black,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        errorStyle: TextStyle(color: Colors.white),
        hintText: text,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(icon, color: Colors.grey),
      ),
      obscureText: obscureText,
      validator: (value) {
        if (isEmail) {
          if (value == null || value.isEmpty) {
            return validator;
          }
          if (!value.endsWith('@soton.ac.uk')) {
                return 'Email must end with @soton.ac.uk';
              }
        } else {
          if (value == null || value.isEmpty) {
            return validator;
          }
        }

        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}
