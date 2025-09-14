import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyThemeData{
  static const Color primary=Color(0xffE2BE7F);
  static const Color secondary=Color(0xff202020);

  static ThemeData lightTheme=ThemeData(
    primaryColor: primary,
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xffE2BE7F)),
        backgroundColor: const Color(0xff202020),
        titleTextStyle: GoogleFonts.aBeeZee(
          fontSize: 20,
          fontWeight:FontWeight.bold,
          color: const Color(0xffE2BE7F),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedItemColor: Colors.white,
        unselectedItemColor: secondary,
        backgroundColor: primary,
      ),
    textTheme: TextTheme(
      titleSmall: GoogleFonts.aBeeZee(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: primary,
      ),
      titleMedium: GoogleFonts.aBeeZee(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: primary,
      ),
      titleLarge: GoogleFonts.aBeeZee(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: primary,
      ),
      bodySmall: GoogleFonts.exo2(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: primary,
      ),
      bodyMedium: GoogleFonts.exo2(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: primary,
      ),
      bodyLarge: GoogleFonts.exo2(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: primary,
      ),

    ),

  );
  static ThemeData darkTheme=ThemeData();

}