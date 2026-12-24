/// Immutable player settings for audio and comfort preferences.
class AudioSettings {
  const AudioSettings({
    this.musicEnabled = true,
    this.sfxEnabled = true,
    this.musicVolume = 0.45,
    this.sfxVolume = 0.85,
    this.reducedMotion = false,
  });

  final bool musicEnabled;
  final bool sfxEnabled;
  final double musicVolume;
  final double sfxVolume;
  final bool reducedMotion;

  bool get isAllMuted => !musicEnabled && !sfxEnabled;

  AudioSettings copyWith({
    bool? musicEnabled,
    bool? sfxEnabled,
    double? musicVolume,
    double? sfxVolume,
    bool? reducedMotion,
  }) {
    return AudioSettings(
      musicEnabled: musicEnabled ?? this.musicEnabled,
      sfxEnabled: sfxEnabled ?? this.sfxEnabled,
      musicVolume: (musicVolume ?? this.musicVolume).clamp(0.0, 1.0),
      sfxVolume: (sfxVolume ?? this.sfxVolume).clamp(0.0, 1.0),
      reducedMotion: reducedMotion ?? this.reducedMotion,
    );
  }
}
