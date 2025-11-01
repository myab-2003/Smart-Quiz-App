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
import 'package:quizapp/features/Auth/Data/Service/auth_service.dart';
import 'package:quizapp/features/Home/presentation/homeview.dart';

class Completesignup extends StatelessWidget {
  Completesignup({super.key});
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
              title: 'Register Here 👇',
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
            buttonname: 'Sign up',
            color: kPrimaryColor,
            OnTap: () async {
              User? user = await _authService.signUp(
                emailController.text,
                passwordController.text,
              );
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
                  message: 'Sign up successfully 😍!',
                  color: Colors.green,
                );
              } else if (user == null) {
                message(
                  context,
                  message: ' ⚠️Sign up failed\n📍Please try again!',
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
