import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class socialbutton extends StatelessWidget {
  const socialbutton({
    super.key,
    required this.name,
    required this.OnTap,
    required this.image,
  });
  final String name;
  final VoidCallback OnTap;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: SizeConfig.defaultSize! * 8,
          width: SizeConfig.defaultSize! * 18,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: KMainColor),
          ),
          child: Center(
            child: TextButton(
              onPressed: OnTap,
              child: Padding(
                padding: EdgeInsets.only(left: SizeConfig.defaultSize! * 3.5),
                child: CustomText(title: name, style: Styles.textStyle1),
              ),
            ),
          ),
        ),
        Positioned(
          top: SizeConfig.defaultSize! * 1.5,
          left: SizeConfig.defaultSize! * 1.5,
          child: Image.asset(
            image,
            width: SizeConfig.defaultSize! * 5,
            height: SizeConfig.defaultSize! * 5,
          ),
        ),
      ],
    );
  }
}
