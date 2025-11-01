import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key , required this.title, this.style ,   this.maxLines,
    this.textAlign,
    this.overflow,
  });
    final String title;
    final TextStyle? style;
     final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: style,
       maxLines: maxLines,
      textAlign: textAlign,
      overflow: overflow,
    );         
  }
}