import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/provider/auth_provider.dart';
import 'package:quizapp/features/Admin/presentation/adminview.dart';
import 'package:quizapp/features/Auth/presentation/Authview.dart';
import 'package:quizapp/features/Home/presentation/homeview.dart';
class AppStartUp extends StatelessWidget {
  const AppStartUp({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    if (!userProvider.isLoggedIn) {
      return const AuthView();
    } else if (userProvider.userType == UserType.admin) {
      return const Adminview();
    } else {
      return const HomeView();
    }
  }
}
