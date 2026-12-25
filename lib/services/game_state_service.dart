import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/audio_settings.dart';
import '../models/chef_character_config.dart';
import '../models/cooking_recipe.dart';
import '../models/player_progress.dart';
import '../models/restaurant_station.dart';
import 'audio_service.dart';
import 'storage_service.dart';

/// Central reactive state controller for Phases 1–4.
/// Keeps business logic cleanly separated from widget trees.
class GameStateService extends ChangeNotifier {
  GameStateService({
    StorageService? storage,
    AudioService? audio,
  })  : _storage = storage ?? StorageService(),
        _audio = audio ?? AudioService();

  final StorageService _storage;
  final AudioService _audio;

  AudioSettings _settings = const AudioSettings();
  PlayerProgress _progress = const PlayerProgress();
  ChefCharacterConfig _characterConfig = const ChefCharacterConfig();
  bool _useCustomAvatarOnHome = false;
  RestaurantLighting _lighting = RestaurantLighting.morning;
  bool _initialized = false;

  AudioSettings get settings => _settings;
  PlayerProgress get progress => _progress;
  ChefCharacterConfig get characterConfig => _characterConfig;
  bool get useCustomAvatarOnHome => _useCustomAvatarOnHome;
  RestaurantLighting get lighting => _lighting;
  bool get isInitialized => _initialized;
  AudioService get audio => _audio;

  Future<void> initialize() async {
    final loadedSettings = await _storage.loadAudioSettings();
    final outfitId = await _storage.loadSelectedOutfitId();
    final loadedCharacter = await _storage.loadCharacterConfig();
    final useCustom = await _storage.loadUseCustomAvatar();
    final loadedLighting = await _storage.loadRestaurantLighting();
    final counters = await _storage.loadProgressCounters();
    _settings = loadedSettings;
    _progress = _progress.copyWith(
      selectedOutfitId: outfitId,
      coins: counters.coins,
      stars: counters.stars,
      dishesCooked: counters.dishesCooked,
    );
    _characterConfig = loadedCharacter;
    _useCustomAvatarOnHome = useCustom;
    _lighting = loadedLighting;
    _audio.applySettings(_settings);
    _initialized = true;
    notifyListeners();
  }

  Future<void> ensureMusicRunning() => _audio.unlockAndStartMusic();

  Future<void> toggleAllSound() async {
    final shouldMute = !_settings.isAllMuted;
    _settings = _settings.copyWith(
      musicEnabled: !shouldMute,
      sfxEnabled: !shouldMute,
    );
    _audio.applySettings(_settings);
    if (!shouldMute) {
      unawaited(_audio.unlockAndStartMusic());
      unawaited(_audio.playToggle());
    }
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setMusicEnabled(bool value) async {
    _settings = _settings.copyWith(musicEnabled: value);
    _audio.applySettings(_settings);
    if (value) {
      unawaited(_audio.unlockAndStartMusic());
    }
    unawaited(_audio.playToggle());
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setSfxEnabled(bool value) async {
    _settings = _settings.copyWith(sfxEnabled: value);
    _audio.applySettings(_settings);
    if (value) {
      unawaited(_audio.playToggle());
    }
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setMusicVolume(double volume) async {
    _settings = _settings.copyWith(musicVolume: volume);
    _audio.applySettings(_settings);
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setSfxVolume(double volume) async {
    _settings = _settings.copyWith(sfxVolume: volume);
    _audio.applySettings(_settings);
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setReducedMotion(bool value) async {
    _settings = _settings.copyWith(reducedMotion: value);
    unawaited(_audio.playToggle());
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> selectOutfitPreview(String outfitId) async {
    if (_progress.selectedOutfitId == outfitId) return;
    _progress = _progress.copyWith(selectedOutfitId: outfitId);
    unawaited(_audio.playSparkle());
    await _storage.saveSelectedOutfitId(outfitId);
    notifyListeners();
  }

  /// Saves the player's customized Kurdish chef and shows it live on the Home Screen.
  Future<void> saveCharacterConfig(
    ChefCharacterConfig config, {
    bool showOnHome = true,
  }) async {
    _characterConfig = config;
    _useCustomAvatarOnHome = showOnHome;
    unawaited(_audio.playStartChime());
    await _storage.saveCharacterConfig(config);
    await _storage.saveUseCustomAvatar(showOnHome);
    notifyListeners();
  }

  /// Switches Home Screen between the live custom chef avatar and the classic illustrated mascot.
  Future<void> setUseCustomAvatarOnHome(bool value) async {
    _useCustomAvatarOnHome = value;
    unawaited(_audio.playToggle());
    await _storage.saveUseCustomAvatar(value);
    notifyListeners();
  }

  /// Cycles restaurant ambiance between Morning Sun, Golden Sunset, and Lantern Night.
  Future<void> cycleLighting() async {
    _lighting = _lighting.next;
    unawaited(_audio.playToggle());
    await _storage.saveRestaurantLighting(_lighting);
    notifyListeners();
  }

  /// Records a completed Kurdish recipe, awarding coins and a bonus star every 3 dishes.
  Future<({int coinsEarned, int starsEarned})> recordDishCooked(
    CookingRecipe recipe,
  ) async {
    final nextDishes = _progress.dishesCooked + 1;
    final bonusStar = (nextDishes % 3 == 0) ? 1 : 0;
    final nextCoins = _progress.coins + recipe.coinReward;
    final nextStars = _progress.stars + bonusStar;

    _progress = _progress.copyWith(
      coins: nextCoins,
      stars: nextStars,
      dishesCooked: nextDishes,
    );
    unawaited(_audio.playBell());
    await _storage.saveProgressCounters(
      coins: nextCoins,
      stars: nextStars,
      dishesCooked: nextDishes,
    );
    notifyListeners();
    return (coinsEarned: recipe.coinReward, starsEarned: bonusStar);
  }

  @override
  void dispose() {
    _audio.dispose();
    super.dispose();
  }
}
