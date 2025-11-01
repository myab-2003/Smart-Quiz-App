import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/SocialMedia_Button.dart';
import 'package:quizapp/core/Utils/widgets/message.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/provider/auth_provider.dart';
import 'package:quizapp/features/Auth/Data/Service/facebook_sign_in_service.dart';
import 'package:quizapp/features/Auth/Data/Service/google_sign_in_service.dart';
import 'package:quizapp/features/Home/presentation/homeview.dart';
class GoogleAuth extends StatelessWidget {
  const GoogleAuth({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SizeConfig.defaultSize! * 2),
        CustomText(title: 'Continue with others ! ', style: Styles.textStyle8),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            socialbutton(
              name: 'Google',
              OnTap: () async {
                User? user = await GoogleSignInService.signInWithGoogle();
                if (user != null) {
                  Provider.of<UserProvider>(
                    context,
                    listen: false,
                  ).login(UserType.normal);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeView()),
                  );

                  message(
                    context,
                    message: 'Welcome ${user.displayName} 😍!',
                    color: Colors.green,
                  );
                } else {
                  message(
                    context,
                    message: '⚠️ Google Sign-In failed, please try again!',
                    color: Colors.red.shade300,
                  );
                }
              },
              image: 'assets/images/google.png',
            ),
            SizedBox(width: SizeConfig.defaultSize! * 1),
            socialbutton(
              name: 'Facebook',
              OnTap: () async {
                User? user = await FacebookSignInService.signInWithFacebook();
                if (user != null) {
                 Provider.of<UserProvider>(
                    context,
                    listen: false,
                  ).login(UserType.normal);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeView()),
                  );

                  message(
                    context,
                    message: 'Welcome ${user.displayName} 😍!',
                    color: Colors.blue,
                  );
                } else {
                  message(
                    context,
                    message: '⚠️ Facebook Sign-In failed, please try again!',
                    color: Colors.red,
                  );
                }
              },
              image: 'assets/images/facebook.png',
            ),
          ],
        ),
      ],
    );
  }
}
