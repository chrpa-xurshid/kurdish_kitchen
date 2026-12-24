import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Builds the consistent Material 3 base theme matching our 2D cartoon game aesthetic.
class AppTheme {
  AppTheme._();

  static ThemeData buildLightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.turquoise,
        primary: AppColors.turquoise,
        secondary: AppColors.saffron,
        tertiary: AppColors.pomegranate,
        surface: AppColors.cream,
        onSurface: AppColors.warmInk,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.parchment,
    );

    return base.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme).apply(
        bodyColor: AppColors.warmInk,
        displayColor: AppColors.warmInk,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.turquoise,
        inactiveTrackColor: AppColors.sand,
        thumbColor: AppColors.saffron,
        overlayColor: AppColors.saffron.withValues(alpha: 0.2),
        trackHeight: 8,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.cream;
          return AppColors.warmInkSoft;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.olive;
          return AppColors.sand;
        }),
        trackOutlineColor: WidgetStateProperty.all(AppColors.warmInk),
        trackOutlineWidth: WidgetStateProperty.all(2),
      ),
    );
  }
}
