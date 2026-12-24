import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Playful, rounded cartoon typography paired with crisp child-friendly legibility.
/// Uses Google Fonts (`Fredoka` display & `Nunito` body) with safe runtime fallbacks
/// so the game always looks clean even when offline.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayTitle({double fontSize = 52, Color color = AppColors.cream}) {
    return GoogleFonts.fredoka(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.05,
      letterSpacing: 0.6,
    );
  }

  static TextStyle heading({double fontSize = 26, Color color = AppColors.warmInk}) {
    return GoogleFonts.fredoka(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.15,
    );
  }

  static TextStyle button({double fontSize = 22, Color color = AppColors.white}) {
    return GoogleFonts.fredoka(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.4,
      shadows: const [
        Shadow(
          color: Color(0x553D261C),
          offset: Offset(0, 2),
          blurRadius: 0,
        ),
      ],
    );
  }

  static TextStyle label({double fontSize = 16, Color color = AppColors.warmInk}) {
    return GoogleFonts.nunito(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      color: color,
      height: 1.2,
    );
  }

  static TextStyle body({double fontSize = 15, Color color = AppColors.warmInkSoft}) {
    return GoogleFonts.nunito(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.4,
    );
  }

  static TextStyle hudNumber({double fontSize = 18, Color color = AppColors.warmInk}) {
    return GoogleFonts.fredoka(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }
}
