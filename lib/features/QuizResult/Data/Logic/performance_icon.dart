import 'package:flutter/material.dart';

IconData getPerformanceIcon(double score) {
  if (score >= 0.9) return Icons.emoji_events;
  if (score >= 0.8) return Icons.star;
  if (score >= 0.6) return Icons.thumb_up;
  if (score >= 0.4) return Icons.trending_up;
  return Icons.refresh;
}
