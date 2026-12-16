import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(FilmController());
  runApp(const MyMovieListApp());
}

class MyMovieListApp extends StatelessWidget {
  const MyMovieListApp({super.key});

  @override
  Widget build(BuildContext context) {
    const bgDark = Color(0xFF0B0D12);
    const surfaceDark = Color(0xFF131720);
    const cardDark = Color(0xFF171C26);
    const boneWhite = Color(0xFFF4F1EA);
    const warmGold = Color(0xFFE0B05C);

    return GetMaterialApp(
      title: 'MyMovieList',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        primaryColor: boneWhite,
        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
        colorScheme: const ColorScheme.dark(
          primary: boneWhite,
          secondary: warmGold,
          surface: surfaceDark,
          onPrimary: bgDark,
          onSecondary: bgDark,
          onSurface: boneWhite,
        ),
        cardTheme: CardThemeData(
          color: cardDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: boneWhite.withValues(alpha: 0.08)),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: bgDark,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: boneWhite,
            letterSpacing: 0.2,
          ),
          iconTheme: const IconThemeData(color: boneWhite),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceDark,
          labelStyle: TextStyle(color: boneWhite.withValues(alpha: 0.68)),
          hintStyle: TextStyle(color: boneWhite.withValues(alpha: 0.38)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(color: boneWhite.withValues(alpha: 0.1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(color: boneWhite.withValues(alpha: 0.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: const Color(0xFF93C5FD).withValues(alpha: 0.45),
              width: 1.4,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFF87171)),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}
