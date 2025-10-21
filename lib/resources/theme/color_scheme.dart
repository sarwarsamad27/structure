import 'package:flutter/material.dart';

class AppColor {
  // 🟢 Green Light Theme
  static ColorScheme greenScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1DAA8B),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xff000000),
    onSecondary: Color(0xFF6A7282),
    primaryContainer: Color(0xFFFFFFFF),
    onPrimaryContainer: Color(0xFF101828),
    outline: Color(0xffD9E5FF),
    secondaryContainer: Color(0xff1DAA8B).withOpacity(0.5),
    onSecondaryContainer: Color(0xFF1DAA8B),

    surface: Color(0xFFF3F4FF),
    onSurface: Color(0xFF7E7E7E),
    shadow: Color(0xffA9A5CA).withOpacity(0.25),
    error: Color(0xFFE53935),
    onError: Colors.white,
  );

  // 💜 Purple Light Theme
static ColorScheme purpleScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF994EF8), 
  onPrimary: Color(0xFFFFFFFF), 
  secondary: Color(0xff000000),   onSecondary: Color(0xFF6A7282), 
  primaryContainer: Color(0xFFFFFFFF), 
  onPrimaryContainer: Color(0xFF101828), 
  outline: Color(0xffD9E5FF), 
  secondaryContainer: Color(0xFF994EF8).withOpacity(0.5),
  onSecondaryContainer: Color(0xFF994EF8), 
  surface: Color(0xFFF3F4FF), 
  onSurface: Color(0xFF7E7E7E),
  shadow: Color(0xffA9A5CA).withOpacity(0.25),
  error: Color(0xFFE53935),
  onError: Colors.white,
);

  // 🔵 Blue Light Theme
  static ColorScheme blueScheme = const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF2196F3),
    onPrimary: Colors.deepOrange,
    secondary: Color(0xFF1976D2),
    onSecondary: Colors.white,
    background: Color(0xFFF3F9FF),
    onBackground: Color(0xFF0D47A1),
    surface: Colors.white,
    onSurface: Color(0xFF1565C0),
    error: Color(0xFFD32F2F),
    onError: Colors.white,
  );

  // 🟠 Orange Light Theme
  static ColorScheme orangeScheme = const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFFF9800),
    onPrimary: Colors.yellow,
    secondary: Color(0xFFF57C00),
    onSecondary: Colors.white,
    background: Color(0xFFFFF8F0),
    onBackground: Color(0xFFE65100),
    surface: Colors.white,
    onSurface: Color(0xFFEF6C00),
    error: Color(0xFFC62828),
    onError: Colors.white,
  );


 static const LinearGradient yellowGradient = LinearGradient(
    colors: [Color(0xffFFBF00), Color(0xffFFD24C)],
  ); 
   static const LinearGradient containerGradient = LinearGradient(
    colors: [Color(0xffffffff), Color(0xffffffff)],
  ); 
  static const Color indicatorBackgroundColor = Color(0xffE8F2FF);
  static const Color orangeContainer = Color(0xffFFBF00);
    static const Color circleContainer = Color(0xFFE3F2FD);

}
