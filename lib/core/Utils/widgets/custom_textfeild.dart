import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';

class Textfeild extends StatefulWidget {
  const Textfeild({
    super.key,
    this.label,
    this.hint,
    required this.controller,
    this.icon,
    this.onChanged,
  });
  final String? label;
  final String? hint;
  final TextEditingController controller;
  final Icon? icon;
  final ValueChanged<String>? onChanged;

  @override
  State<Textfeild> createState() => _TextfeildState();
}

class _TextfeildState extends State<Textfeild> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon: widget.icon,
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
