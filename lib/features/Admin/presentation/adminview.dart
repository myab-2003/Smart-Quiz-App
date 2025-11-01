import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';
import 'package:quizapp/core/provider/auth_provider.dart';
import 'package:quizapp/features/Admin/presentation/view/adminbody.dart';
import 'package:quizapp/features/Auth/presentation/Authview.dart';

class Adminview extends StatelessWidget {
  const Adminview({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbar(
        text: 'Admin Dashboard',
        iconData: Icons.logout,
        OnTap: () {
          Provider.of<UserProvider>(context, listen: false).logout();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const AuthView()),
            (route) => false,
          );
        },
      ),
      body: AdminBoody(),
    );
  }
}
