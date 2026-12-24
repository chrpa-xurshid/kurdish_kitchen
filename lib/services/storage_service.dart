import 'package:shared_preferences/shared_preferences.dart';
import '../models/audio_settings.dart';

/// Persists player settings and lightweight progress locally on device.
/// Collects zero personal data (child-friendly by design).
class StorageService {
  static const String _musicEnabledKey = 'kk_music_enabled';
  static const String _sfxEnabledKey = 'kk_sfx_enabled';
  static const String _musicVolumeKey = 'kk_music_volume';
  static const String _sfxVolumeKey = 'kk_sfx_volume';
  static const String _reducedMotionKey = 'kk_reduced_motion';
  static const String _selectedOutfitKey = 'kk_selected_outfit';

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
}
