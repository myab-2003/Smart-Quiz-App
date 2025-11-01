import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:quizapp/core/Utils/constants.dart';
class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key, this.num});
  final double? num;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: num ?? 0.0),
      child: LoadingAnimationWidget.inkDrop(color: Kgreycolor, size: 40),
    );
  }
}
