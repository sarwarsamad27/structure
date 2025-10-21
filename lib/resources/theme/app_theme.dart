import 'package:google_fonts/google_fonts.dart';
import 'package:structure/resources/theme/color_scheme.dart';
import 'package:structure/resources/theme/text_theme.dart';
import 'package:structure/utils/basic_exports.dart';
import 'gradient_theme_extension.dart';

class AppTheme {
  static ThemeData _base(ColorScheme scheme, GradientThemeExtension gradient) {
    return ThemeData(
      colorScheme: scheme,
      textTheme: GoogleFonts.latoTextTheme(AppText.theme(scheme)),
      scaffoldBackgroundColor: scheme.background,

      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,

        backgroundColor: scheme.primary,
        iconTheme: IconThemeData(color: scheme.onPrimary),
        titleTextStyle: GoogleFonts.poppins(
          color: scheme.onPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      extensions: [gradient],
    );
  }

  // 🟢 Green Themea
  static final ThemeData greenTheme = _base(
    AppColor.greenScheme,
    const GradientThemeExtension(
      primaryGradient: LinearGradient(
        colors: [Color(0xFF349591), Color(0xFF52BB6C)],
      ),
      navBarGradient: LinearGradient(
        colors: [Color(0xFFA5D6A7), Color(0xFF1B5E20)],
      ),
      buttonGradient: LinearGradient(
        colors: [Color(0xFF2D7A5F), Color(0xFF1F5A45)],
      ),
    ),
  );
  // 💜 Purple Light Theme
  static final ThemeData purpleTheme = _base(
    AppColor.purpleScheme,
    const GradientThemeExtension(
      primaryGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF945CF1), Color(0xffD695F9)],
      ),
      navBarGradient: LinearGradient(
        colors: [Color(0xFF945CF1), Color(0xFF945CF1)],
      ),
      buttonGradient: LinearGradient(
        colors: [Color(0xFF945CF1), Color(0xFF945CF1)],
      ),
    ),
  );

  // 🔵 Blue Theme
  static final ThemeData blueTheme = _base(
    AppColor.blueScheme,
    const GradientThemeExtension(
      primaryGradient: LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
      ),
      navBarGradient: LinearGradient(
        colors: [Color(0xFFBBDEFB), Color(0xFF0D47A1)],
      ),
      buttonGradient: LinearGradient(
        colors: [Color(0xFF64B5F6), Color(0xFF1976D2)],
      ),
    ),
  );

  // 🟠 Orange Theme
  static final ThemeData orangeTheme = _base(
    AppColor.orangeScheme,
    const GradientThemeExtension(
      primaryGradient: LinearGradient(
        colors: [Color(0xFFFF9800), Color(0xFFF57C00)],
      ),
      navBarGradient: LinearGradient(
        colors: [Color(0xFFFFCC80), Color(0xFFF57C00)],
      ),
      buttonGradient: LinearGradient(
        colors: [Color(0xFFFFB74D), Color(0xFFE65100)],
      ),
    ),
  );
}
