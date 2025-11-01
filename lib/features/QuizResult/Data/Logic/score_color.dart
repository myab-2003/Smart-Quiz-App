import 'package:flutter/material.dart';

Color getScoreColor(double score) {
  if (score >= 0.9) return Colors.green;
  if (score >= 0.8) return Colors.orange;
  return Colors.redAccent;
}
