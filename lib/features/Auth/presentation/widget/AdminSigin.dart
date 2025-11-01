import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';
import 'package:quizapp/core/Utils/widgets/custom_textfeild.dart';
import 'package:quizapp/core/Utils/widgets/message.dart';
import 'package:quizapp/core/Utils/widgets/password_textfield.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/provider/auth_provider.dart';
import 'package:quizapp/features/Admin/presentation/adminview.dart';
import 'package:quizapp/features/Auth/Data/Service/auth_service.dart';
class AdminSignIn extends StatelessWidget {
  AdminSignIn({super.key});
  final AuthService _authService = AuthService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 1),
      child: Column(
        children: [
          SizedBox(height: SizeConfig.defaultSize! * 4),
          Center(
            child: CustomText(
              title: 'Welcome Admin 👋',
              style: Styles.textStyle4,
            ),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 4),
          Textfeild(
            label: 'Email',
            hint: 'Enter your Email',
            controller: emailController,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          confirmPassword(
            passlabel: 'Password',
            passhint: 'Enter Password',
            controller: passwordController,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 4),
          MainCustombuttons(
            buttonname: 'Sign In',
            color: kPrimaryColor,
            OnTap: () async {
              User? user = await _authService.signIn(
                emailController.text.trim(),
                passwordController.text.trim(),
              );

              if (user != null) {
                String? role = await _authService.getUserRole(user.uid);

                if (role == 'admin') {
                 Provider.of<UserProvider>(
                    context,
                    listen: false,
                  ).login(UserType.admin);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const Adminview()),
                  );

                  message(
                    context,
                    message: 'Welcome Admin 😎!',
                    color: Colors.green,
                  );
                } else {
                  message(
                    context,
                    message:
                        '⚠️ Access Denied\nYour account has no valid role!',
                    color: Colors.red.shade300,
                  );
                }
              } else {
                message(
                  context,
                  message: '⚠️ Sign In failed\n📍Please try again!',
                  color: Colors.red.shade300,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
