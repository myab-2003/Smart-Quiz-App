import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/provider/auth_provider.dart';
import 'package:quizapp/features/Auth/presentation/Authview.dart';
class Titlewidget extends StatelessWidget {
  const Titlewidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(top: SizeConfig.defaultSize! * 3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(title: 'Smart Quiz', style: Styles.textStyle2),
            IconButton(onPressed: (){
              Provider.of<UserProvider>(context, listen: false).logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const AuthView()),
                (route) => false,
              );
            }, icon: const Icon(Icons.logout , size: 30,))
          ],
        ),
      );
  }
}