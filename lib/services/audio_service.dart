import 'package:audioplayers/audioplayers.dart';
import '../core/constants/app_assets.dart';
import '../models/audio_settings.dart';

/// Manages friendly looping background music and tactile game sound effects.
/// Wrapped in safe guards so web autoplay policies or headless tests never crash.
class AudioService {
  AudioService({this.enabled = true});

  final bool enabled;
  AudioPlayer? _musicPlayer;
  AudioPlayer? _sfxPlayer;
  AudioSettings _settings = const AudioSettings();
  bool _musicStarted = false;
  bool _isDisposed = false;

  void applySettings(AudioSettings settings) {
    _settings = settings;
    if (!enabled) return;
    _syncMusicState();
  }

  Future<void> unlockAndStartMusic() async {
    if (!enabled || _isDisposed || !_settings.musicEnabled) return;
    if (_musicStarted) {
      await _syncMusicState();
      return;
    }
    try {
      _musicPlayer ??= AudioPlayer(playerId: 'kk_music');
      await _musicPlayer!.setReleaseMode(ReleaseMode.loop);
      await _musicPlayer!.setVolume(_settings.musicVolume);
      await _musicPlayer!.play(AssetSource(AppAssets.musicTheme));
      _musicStarted = true;
    } catch (_) {
      // Audio playback may be blocked until user gesture on web or unavailable in tests.
    }
  }

  Future<void> _syncMusicState() async {
    final player = _musicPlayer;
    if (player == null || _isDisposed) return;
    try {
      await player.setVolume(_settings.musicVolume);
      if (_settings.musicEnabled) {
        if (!_musicStarted) {
          await unlockAndStartMusic();
        } else {
          await player.resume();
        }
      } else {
        await player.pause();
      }
    } catch (_) {
      // Ignore safely if player is not yet active.
    }
  }

  Future<void> playButtonTap() => _playSfx(AppAssets.sfxButtonTap);

  Future<void> playStartChime() => _playSfx(AppAssets.sfxPlayChime);

  Future<void> playToggle() => _playSfx(AppAssets.sfxToggle);

  Future<void> playSparkle() => _playSfx(AppAssets.sfxSparkle);

  Future<void> playChop() => _playSfx(AppAssets.sfxChop);

  Future<void> playStir() => _playSfx(AppAssets.sfxStir);

  Future<void> playSizzle() => _playSfx(AppAssets.sfxSizzle);

  Future<void> playPour() => _playSfx(AppAssets.sfxPour);

  Future<void> playBell() => _playSfx(AppAssets.sfxBell);

  Future<void> _playSfx(String assetPath) async {
    if (!enabled ||
        _isDisposed ||
        !_settings.sfxEnabled ||
        _settings.sfxVolume <= 0) {
      return;
    }
    try {
      _sfxPlayer ??= AudioPlayer(playerId: 'kk_sfx');
      await _sfxPlayer!.stop();
      await _sfxPlayer!.setVolume(_settings.sfxVolume);
      await _sfxPlayer!.play(AssetSource(assetPath));
    } catch (_) {
      // Ignore playback errors in restricted/headless environments.
    }
  }

  Future<void> dispose() async {
    _isDisposed = true;
    try {
      await _musicPlayer?.dispose();
      await _sfxPlayer?.dispose();
    } catch (_) {
      // No-op on dispose failure.
    }
  }
}
