import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Auth/presentation/widget/AdminSigin.dart';
import 'package:quizapp/features/Auth/presentation/widget/CustomHeader.dart';
import 'package:quizapp/features/Auth/presentation/widget/completesignin.dart';
import 'package:quizapp/features/Auth/presentation/widget/completesignup.dart';
import 'package:quizapp/features/Auth/presentation/widget/toggle_button.dart';

class Completebody extends StatefulWidget {
  const Completebody({super.key});
  @override
  State<Completebody> createState() => _CompletebodyState();
}

class _CompletebodyState extends State<Completebody> {
  int _buttonindex = 0;
  final _widget = [
    // Completed Task Widget
    Completesignin(),
    // Pending Task Widget
    Completesignup(),
    // Incomplete Task Widget
    AdminSignIn(),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: SizeConfig.defaultSize! * 3),
        CustomHeader(),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        CustomText(
          title: ' Who are you ?  ',
          style: Styles.textStyle4.copyWith(
            color: Kwhitecolor.withOpacity(0.65),
          ),
        ),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ToggleButton(
              title: 'Student  ',
              isActive: _buttonindex == 0,
              onTap: () {
                setState(() {
                  _buttonindex = 0;
                });
              },
            ),
            ToggleButton(
              title: 'Register',
              isActive: _buttonindex == 1,
              onTap: () {
                setState(() {
                  _buttonindex = 1;
                });
              },
            ),
            ToggleButton(
              title: 'Admin',
              isActive: _buttonindex == 2,
              onTap: () {
                setState(() {
                  _buttonindex = 2;
                });
              },
            ),
          ],
        ),
        _widget[_buttonindex],
      ],
    );
  }
}
