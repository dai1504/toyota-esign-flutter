import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final controller;
  // ignore: prefer_typing_uninitialized_variables
  final validator;
  final String labelText;
  final bool obscureText;
  // ignore: prefer_typing_uninitialized_variables
  final onSaved;
  const MyTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.obscureText,
    this.validator,
    this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextFormField(
          validator: validator,
          onSaved: onSaved,
          controller: controller,
          cursorColor: const Color(0xFFD03131),
          obscureText: obscureText,
          style: const TextStyle(
            color: Color(0xFF212121),
            fontSize: 20,
          ),
          decoration: InputDecoration(
            labelText: labelText,
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF212121)),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD03131)),
            ),
            labelStyle: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color(0xFF979797),
            ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            floatingLabelStyle: const TextStyle(
              color: Color(0xFFD03131),
              fontSize: 22,
            ),
            filled: false,
          )),
    );
  }
}
