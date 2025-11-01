import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';

class confirmPassword extends StatefulWidget {
  final String passlabel;
  final String passhint;
  final TextEditingController controller;
  const confirmPassword({
    super.key,
    required this.passlabel,
    required this.passhint,
    required this.controller,
  });

  @override
  State<confirmPassword> createState() => _confirmPasswordState();
}

class _confirmPasswordState extends State<confirmPassword> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: _obscureText,
      decoration: InputDecoration(
        labelText: widget.passlabel,
        hintText: widget.passhint,
        suffixIcon: IconButton(
          icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: KMainColor.withOpacity(0.3), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Kgreycolor, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: KMainColor.withOpacity(0.6), width: 6),
        ),
      ),
    );
  }
}
