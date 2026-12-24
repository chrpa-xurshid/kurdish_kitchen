import 'package:material_ui/material_ui.dart';

/// Warm, joyful 2D cartoon color palette inspired by Kurdish heritage:
/// Zagros turquoise, saffron gold, pomegranate coral, terracotta, and warm cream.
class AppColors {
  AppColors._();

  // Brand accents
  static const Color turquoise = Color(0xFF1FA8A0);
  static const Color turquoiseDark = Color(0xFF127A74);
  static const Color turquoiseLight = Color(0xFF56D4CC);

  static const Color saffron = Color(0xFFF4B942);
  static const Color saffronDark = Color(0xFFC98718);
  static const Color saffronLight = Color(0xFFFFDE82);

  static const Color pomegranate = Color(0xFFE85D4A);
  static const Color pomegranateDark = Color(0xFFB33827);
  static const Color pomegranateLight = Color(0xFFFF8E7D);

  static const Color olive = Color(0xFF5FA659);
  static const Color oliveDark = Color(0xFF3E7839);
  static const Color oliveLight = Color(0xFF91D18B);

  static const Color terracotta = Color(0xFFC96A42);
  static const Color terracottaDark = Color(0xFF964625);

  static const Color skyBlue = Color(0xFF4C9FD4);
  static const Color skyBlueDark = Color(0xFF2B6F9E);

  static const Color berry = Color(0xFF8C5BA8);
  static const Color berryDark = Color(0xFF62377A);

  // Neutrals (warm ink instead of harsh pure black)
  static const Color cream = Color(0xFFFFF8EC);
  static const Color parchment = Color(0xFFF7EBD6);
  static const Color sand = Color(0xFFEBD4B0);
  static const Color warmInk = Color(0xFF3D261C);
  static const Color warmInkSoft = Color(0xFF6D4C3D);
  static const Color white = Color(0xFFFFFFFF);

  // Glass / overlay tints
  static const Color scrimWarm = Color(0x662B1911);
  static const Color pillBackground = Color(0xF0FFF8EC);
  static const Color cardShadow = Color(0x383D261C);

  // Gradients
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFFFE48D), saffron, Color(0xFFE89F24)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient turquoiseGradient = LinearGradient(
    colors: [turquoiseLight, turquoise, turquoiseDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient playGradient = LinearGradient(
    colors: [Color(0xFF8AD86B), olive, oliveDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient coralGradient = LinearGradient(
    colors: [pomegranateLight, pomegranate, pomegranateDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient parchmentGradient = LinearGradient(
    colors: [cream, parchment],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
