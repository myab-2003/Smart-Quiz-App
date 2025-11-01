import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class Discription extends StatelessWidget {
  const Discription({super.key});

  @override
  Widget build(BuildContext context) {
    return  CustomText(
                      title: "Let's test your knowledge 😍!",
                      style: Styles.textStyle1.copyWith(
                        color: Kwhitecolor.withOpacity(0.5),
                      ),
                    );
  }
}