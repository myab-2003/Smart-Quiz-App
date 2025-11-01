import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';

final ThemeData lightTheme = ThemeData.light().copyWith(
  primaryColor: KMainColor,
  scaffoldBackgroundColor: Kwhitecolor,
  textTheme: GoogleFonts.montserratTextTheme(ThemeData.light().textTheme),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: KAtractivecolor,
    selectionHandleColor: Kgreycolor,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Kwhitecolor,
    elevation: 0,
    centerTitle: true,
  ),
  cardTheme: CardThemeData(
    color: KMainColor.withOpacity(0.4),
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: KMainColor,
      foregroundColor: Kwhitecolor,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.defaultSize! * 2,
        vertical: SizeConfig.defaultSize! * 1,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Kwhitecolor,
    labelStyle: TextStyle(color: Kgreycolor),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: KMainColor),
      borderRadius: BorderRadius.circular(12),
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: SizeConfig.defaultSize! * 2,
      vertical: SizeConfig.defaultSize! * 2,
    ),
  ),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Kwhitecolor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: KMainColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: KMainColor, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: SizeConfig.defaultSize! * 3,
        vertical: SizeConfig.defaultSize! * 1.5,
      ),
    ),
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: KMainColor,
    contentTextStyle: TextStyle(color: Kwhitecolor),
  ),
);
