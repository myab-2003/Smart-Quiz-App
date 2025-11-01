String getPerformanceMessage(double score) {
  if (score >= 0.9) return 'Excellent 😍!';
  if (score >= 0.8) return 'Very Good 😊!';
  if (score >= 0.6) return 'Good 👌!';
  if (score >= 0.4) return 'Keep Practicing !';
  return 'Try Again';
}
