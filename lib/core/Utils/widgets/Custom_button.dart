import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';

class MainCustombuttons extends StatelessWidget {
  const MainCustombuttons({
    super.key,
    required this.buttonname,
    required this.OnTap,
    this.textstyle,
    this.color,
  });
  final String buttonname;
  final VoidCallback OnTap;
  final TextStyle? textstyle;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 4),
      child: Material(
        color:  color ?? Theme.of(context).primaryColor.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: OnTap,
          borderRadius: BorderRadius.circular(15),
          child: SizedBox(
            height: SizeConfig.defaultSize! * 6,
            width: double.infinity,
            child: Center(
              child: Text(buttonname, style: textstyle ?? Styles.textStyle4),
            ),
          ),
        ),
      ),
    );
  }
}
