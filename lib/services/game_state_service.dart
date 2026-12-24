import 'package:flutter/foundation.dart';
import '../models/audio_settings.dart';
import '../models/player_progress.dart';
import 'audio_service.dart';
import 'storage_service.dart';

/// Central reactive state controller for Phase 1.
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
  bool _initialized = false;

  AudioSettings get settings => _settings;
  PlayerProgress get progress => _progress;
  bool get isInitialized => _initialized;
  AudioService get audio => _audio;

  Future<void> initialize() async {
    final loadedSettings = await _storage.loadAudioSettings();
    final outfitId = await _storage.loadSelectedOutfitId();
    _settings = loadedSettings;
    _progress = _progress.copyWith(selectedOutfitId: outfitId);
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
      await _audio.unlockAndStartMusic();
      await _audio.playToggle();
    }
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setMusicEnabled(bool value) async {
    _settings = _settings.copyWith(musicEnabled: value);
    _audio.applySettings(_settings);
    if (value) {
      await _audio.unlockAndStartMusic();
    }
    await _audio.playToggle();
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> setSfxEnabled(bool value) async {
    _settings = _settings.copyWith(sfxEnabled: value);
    _audio.applySettings(_settings);
    if (value) {
      await _audio.playToggle();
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
    await _audio.playToggle();
    await _storage.saveAudioSettings(_settings);
    notifyListeners();
  }

  Future<void> selectOutfitPreview(String outfitId) async {
    if (_progress.selectedOutfitId == outfitId) return;
    _progress = _progress.copyWith(selectedOutfitId: outfitId);
    await _audio.playSparkle();
    await _storage.saveSelectedOutfitId(outfitId);
    notifyListeners();
  }

  @override
  void dispose() {
    _audio.dispose();
    super.dispose();
  }
}
