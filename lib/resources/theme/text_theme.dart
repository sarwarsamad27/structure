import 'package:google_fonts/google_fonts.dart';
import 'package:structure/utils/basic_exports.dart';

class AppText {
  static TextTheme theme(ColorScheme scheme) {
    return TextTheme(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 30.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 28.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 24.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 20.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 14.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: 12.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: 14.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w300,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 12.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w600,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 22.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      displayLarge: GoogleFonts.poppins(
        fontSize: 26.sp,
        color: scheme.onPrimary,
        fontWeight: FontWeight.bold,
      ),
    );

    TextTheme(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 30.sp,
        fontWeight: FontWeight.w400,
        color: scheme.onPrimary,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
        color: scheme.onPrimary,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        color: scheme.onPrimary,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: scheme.onPrimary,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        color: scheme.onPrimary,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: scheme.onPrimary,
      ),
    );
  }
}
