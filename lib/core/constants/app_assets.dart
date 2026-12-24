/// Centralized paths for all custom original game assets.
/// Never scatter raw asset path strings across UI widgets.
class AppAssets {
  AppAssets._();

  // Backgrounds
  static const String homeBackground =
      'assets/images/backgrounds/home_background.jpg';
  static const String restaurantInterior =
      'assets/images/backgrounds/restaurant_interior.jpg';

  // Characters
  static const String chefMascot = 'assets/images/characters/chef_mascot.png';

  // Dishes
  static const String dishDolma = 'assets/images/dishes/dish_dolma.png';
  static const String dishTea = 'assets/images/dishes/dish_tea.png';

  // UI Icons
  static const String iconCoin = 'assets/images/ui/icon_coin.png';

  // Audio — relative to `assets/` because audioplayers AssetSource prefixes `assets/`
  static const String musicTheme = 'audio/music/kurdish_kitchen_theme.wav';
  static const String sfxButtonTap = 'audio/sfx/btn_tap.wav';
  static const String sfxPlayChime = 'audio/sfx/play_chime.wav';
  static const String sfxToggle = 'audio/sfx/toggle.wav';
  static const String sfxSparkle = 'audio/sfx/sparkle.wav';
}
