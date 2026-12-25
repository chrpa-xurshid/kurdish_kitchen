import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/audio_settings.dart';
import '../models/chef_character_config.dart';
import '../models/restaurant_station.dart';

/// Persists player settings and lightweight customization locally on device.
/// Collects zero personal data (child-friendly by design).
class StorageService {
  static const String _musicEnabledKey = 'kk_music_enabled';
  static const String _sfxEnabledKey = 'kk_sfx_enabled';
  static const String _musicVolumeKey = 'kk_music_volume';
  static const String _sfxVolumeKey = 'kk_sfx_volume';
  static const String _reducedMotionKey = 'kk_reduced_motion';
  static const String _selectedOutfitKey = 'kk_selected_outfit';
  static const String _characterConfigKey = 'kk_character_config_v2';
  static const String _useCustomAvatarKey = 'kk_use_custom_avatar';
  static const String _lightingKey = 'kk_restaurant_lighting';
  static const String _coinsKey = 'kk_coins';
  static const String _starsKey = 'kk_stars';
  static const String _dishesCookedKey = 'kk_dishes_cooked';

  Future<({int coins, int stars, int dishesCooked})> loadProgressCounters() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return (
        coins: prefs.getInt(_coinsKey) ?? 120,
        stars: prefs.getInt(_starsKey) ?? 3,
        dishesCooked: prefs.getInt(_dishesCookedKey) ?? 0,
      );
    } catch (_) {
      return (coins: 120, stars: 3, dishesCooked: 0);
    }
  }

  Future<void> saveProgressCounters({
    required int coins,
    required int stars,
    required int dishesCooked,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_coinsKey, coins);
      await prefs.setInt(_starsKey, stars);
      await prefs.setInt(_dishesCookedKey, dishesCooked);
    } catch (_) {
      // Gracefully ignore storage errors.
    }
  }

  Future<AudioSettings> loadAudioSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return AudioSettings(
        musicEnabled: prefs.getBool(_musicEnabledKey) ?? true,
        sfxEnabled: prefs.getBool(_sfxEnabledKey) ?? true,
        musicVolume: prefs.getDouble(_musicVolumeKey) ?? 0.45,
        sfxVolume: prefs.getDouble(_sfxVolumeKey) ?? 0.85,
        reducedMotion: prefs.getBool(_reducedMotionKey) ?? false,
      );
    } catch (_) {
      return const AudioSettings();
    }
  }

  Future<void> saveAudioSettings(AudioSettings settings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_musicEnabledKey, settings.musicEnabled);
      await prefs.setBool(_sfxEnabledKey, settings.sfxEnabled);
      await prefs.setDouble(_musicVolumeKey, settings.musicVolume);
      await prefs.setDouble(_sfxVolumeKey, settings.sfxVolume);
      await prefs.setBool(_reducedMotionKey, settings.reducedMotion);
    } catch (_) {
      // Gracefully ignore storage errors in restricted environments.
    }
  }

  Future<String> loadSelectedOutfitId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_selectedOutfitKey) ?? 'zagros_turquoise';
    } catch (_) {
      return 'zagros_turquoise';
    }
  }

  Future<void> saveSelectedOutfitId(String outfitId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_selectedOutfitKey, outfitId);
    } catch (_) {
      // Gracefully ignore storage errors.
    }
  }

  Future<ChefCharacterConfig> loadCharacterConfig() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_characterConfigKey);
      if (raw == null || raw.isEmpty) return const ChefCharacterConfig();
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return ChefCharacterConfig.fromJson(decoded);
      }
      return const ChefCharacterConfig();
    } catch (_) {
      return const ChefCharacterConfig();
    }
  }

  Future<void> saveCharacterConfig(ChefCharacterConfig config) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_characterConfigKey, jsonEncode(config.toJson()));
    } catch (_) {
      // Gracefully ignore storage errors.
    }
  }

  Future<bool> loadUseCustomAvatar() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_useCustomAvatarKey) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> saveUseCustomAvatar(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_useCustomAvatarKey, value);
    } catch (_) {
      // Gracefully ignore storage errors.
    }
  }

  Future<RestaurantLighting> loadRestaurantLighting() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_lightingKey);
      if (raw != null) {
        for (final mode in RestaurantLighting.values) {
          if (mode.name == raw) return mode;
        }
      }
      return RestaurantLighting.morning;
    } catch (_) {
      return RestaurantLighting.morning;
    }
  }

  Future<void> saveRestaurantLighting(RestaurantLighting lighting) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_lightingKey, lighting.name);
    } catch (_) {
      // Gracefully ignore storage errors.
    }
  }
}
