import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// ─── Colour palette (from CUKURIN Design Guideline) ─────────────────────────
class AppColors {
  AppColors._();

  static const Color charcoal = Color(0xFF292A2D);
  static const Color charcoalLight = Color(0xFF3A3B40);
  static const Color charcoalDark = Color(0xFF25262A);

  static const Color amber = Color(0xFFF59E0B); // accent on dark bg
  static const Color amberDark = Color(0xFFB45309); // accent on white bg

  static const Color ink = Color(0xFF09051C); // body text on white
  static const Color surface = Color(0xFFFAFDFF); // background tint
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray = Color(0xFF6B7280);
  static const Color barberRed = Color(0xFFC8102E);
  static const Color success = Color(0xFF16A34A);

  static const Color inputBorder = Color(0xFFF4F4F4);
  static const Color shadowColor = Color(0x1A000000); // 10% black
}

/// ─── Gradients ────────────────────────────────────────────────────────────────
class AppGradients {
  AppGradients._();

  /// Primary dark gradient (charcoal direction ~113°)
  static const LinearGradient primary = LinearGradient(
    begin: Alignment(-0.6, -1.0),
    end: Alignment(0.6, 1.0),
    colors: [Color(0xFF3A3B40), Color(0xFF25262A)],
  );

  /// Button gradient (same dark gradient)
  static const LinearGradient button = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3A3B40), Color(0xFF25262A)],
  );
}

/// ─── Text styles (Inter via google_fonts) ────────────────────────────────────
class AppTextStyles {
  AppTextStyles._();

  static TextStyle display({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, height: 1.25, color: color);

  static TextStyle title({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, height: 1.33, color: color);

  static TextStyle heading({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, height: 1.4, color: color);

  static TextStyle subheading({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, height: 1.5, color: color);

  static TextStyle body({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.57, color: color);

  static TextStyle bodyMedium({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, height: 1.57, color: color);

  static TextStyle caption({Color color = AppColors.gray}) =>
      GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, height: 1.5, color: color);

  static TextStyle captionBold({Color color = AppColors.ink}) =>
      GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, height: 1.5, color: color);

  static TextStyle micro({Color color = AppColors.gray}) =>
      GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, height: 1.45, color: color);
}

/// ─── Shadows ─────────────────────────────────────────────────────────────────
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0F000000), blurRadius: 12, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x08000000), blurRadius: 4, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> button = [
    BoxShadow(color: Color(0x26000000), blurRadius: 16, offset: Offset(0, 6)),
  ];

  static const List<BoxShadow> input = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2)),
  ];
}

/// ─── ThemeData ───────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: const ColorScheme.light(
          primary: AppColors.charcoal,
          secondary: AppColors.amber,
          surface: AppColors.white,
        ),
        textTheme: GoogleFonts.interTextTheme(),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.amber, width: 1.5),
          ),
        ),
      );
}
