import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';

final ThemeData darkTheme = ThemeData.dark().copyWith(
  primaryColor: KMainColor,
  scaffoldBackgroundColor: Kblackcolor,
  textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: Kwhitecolor,
    // selectionHandleColor: Kgreycolor,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: KMainColor,
    elevation: 0,
    centerTitle: true,
  ),
  cardTheme: CardThemeData(
    color: KMainColor.withOpacity(0.2),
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
    fillColor: Kblackcolor,
    labelStyle: TextStyle(color: Kgreycolor),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: KMainColor),
      borderRadius: BorderRadius.circular(20),
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: SizeConfig.defaultSize! * 2,
      vertical: SizeConfig.defaultSize! * 2,
    ),
  ),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Kgreycolor,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: KMainColor.withOpacity(0.6), width: 6),
      ),
    ),
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: KMainColor,
    contentTextStyle: TextStyle(color: Kwhitecolor),
  ),
);
