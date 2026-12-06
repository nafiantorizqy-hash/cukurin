import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Color tokens matched to CUKURIN Figma (Barbershop-Revisi).
class AppColors {
  AppColors._();

  static const Color charcoal = Color(0xFF292A2D);
  static const Color charcoalLight = Color(0xFF3A3B40);
  static const Color charcoalDark = Color(0xFF25262A);
  static const Color charcoalMuted = Color(0xFF1F1F23);

  static const Color amber = Color(0xFFF59E0B);
  static const Color amberDark = Color(0xFFB45309);
  static const Color amberLight = Color(0xFFFFC174);
  static const Color amberTint = Color(0xFFFEF5E7);
  static const Color sandText = Color(0xFFD8C3AD);

  static const Color ink = Color(0xFF09051C);
  static const Color bodyMuted = Color(0xFF3B3B3B);
  static const Color surface = Color(0xFFFAFDFF);
  static const Color offWhite = Color(0xFFFEFEFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray = Color(0xFF828282);
  static const Color grayLight = Color(0xFFE5E7EB);
  static const Color inputBorder = Color(0xFFF4F4F4);

  static const Color success = Color(0xFF22C55E);
  static const Color danger = Color(0xFFEF4444);
  static const Color infoBlue = Color(0xFF2563EB);
}

/// Gradients from Figma design tokens.
class AppGradients {
  AppGradients._();

  static const LinearGradient primary = LinearGradient(
    begin: Alignment(-0.6, -1.0),
    end: Alignment(0.6, 1.0),
    colors: [AppColors.charcoalLight, AppColors.charcoalDark],
  );

  static const LinearGradient button = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.charcoalLight, AppColors.charcoalDark],
  );
}

/// Typography using Inter via google_fonts.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle display({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        height: 1.2,
        letterSpacing: 0.5,
        color: color,
      );

  static TextStyle heroTitle({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 31,
        fontWeight: FontWeight.w700,
        height: 1.31,
        color: color,
      );

  static TextStyle title({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 25,
        fontWeight: FontWeight.w700,
        height: 1.31,
        color: color,
      );

  static TextStyle heading({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.31,
        color: color,
      );

  static TextStyle subheading({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: color,
      );

  static TextStyle sectionTitle({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: color,
      );

  static TextStyle body({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle bodyMedium({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.5,
        color: color,
      );

  static TextStyle caption({Color color = AppColors.gray}) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle captionBold({Color color = AppColors.ink}) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 1.5,
        color: color,
      );

  static TextStyle micro({Color color = AppColors.gray}) =>
      GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: color,
      );
}

/// Soft elevation shadows matching Figma specs.
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> button = [
    BoxShadow(
      color: Color(0x1F000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> input = [
    BoxShadow(
      color: Color(0x12292A2D),
      blurRadius: 28,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> bottomBar = [
    BoxShadow(
      color: Color(0x1A292A2D),
      blurRadius: 32,
      offset: Offset(0, 0),
    ),
  ];
}

/// Application ThemeData using material_ui.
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
        fontFamily: GoogleFonts.inter().fontFamily,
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
