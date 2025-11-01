import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    required this.text,
    this.OnTap,
    this.iconData,
  });
  final String text;
  final VoidCallback? OnTap;
  final IconData? iconData;
  @override
  Size get preferredSize => Size.fromHeight(SizeConfig.defaultSize! * 8);
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return AppBar(
      automaticallyImplyLeading: true,
      elevation: 0,
      centerTitle: true,
      title: Text(text, style: Styles.textStyle6),
      actions: [
        if (iconData != null)
          Padding(
            padding: EdgeInsets.only(
              right: SizeConfig.defaultSize! * 0.5,
              top: SizeConfig.defaultSize! * 1,
              left: SizeConfig.defaultSize! * 1,
            ),
            child: IconButton(onPressed: OnTap, icon: Icon(iconData, size: 30)),
          ),
      ],
    );
  }
}
