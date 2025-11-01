import 'package:flutter/material.dart';

class SearchTextfeild extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final IconButton? prefixIcon;
  final IconButton? suffixIcon;
  const SearchTextfeild({
    super.key,
    required this.controller,
    required this.hint,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      style: TextStyle(
        color: Theme.of(
          context,
        ).textTheme.bodyLarge?.color, // أو Colors.white لو الوضع داكن
      ),
    );
  }
}
