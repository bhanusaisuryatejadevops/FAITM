import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants.dart';

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: primaryColor,
  scaffoldBackgroundColor: backgroundLight,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black),
    iconTheme: IconThemeData(color: Colors.black),
  ),
  colorScheme: ColorScheme.fromSwatch().copyWith(primary: primaryColor, secondary: secondaryColor),
  textTheme: GoogleFonts.interTextTheme(),
  floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: primaryColor),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: primaryColor,
  scaffoldBackgroundColor: backgroundDark,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
  floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: primaryColor),
);
