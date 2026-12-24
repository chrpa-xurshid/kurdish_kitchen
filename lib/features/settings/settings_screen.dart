import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_button.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';
import '../../shared/widgets/kurdish_pattern_painter.dart';

/// Fully working Settings screen with persisted music, sound effects,
/// gentle motion toggle, test chime button, and Child-Safe Promise panel.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameState,
      builder: (context, _) {
        final s = gameState.settings;

        return CartoonScaffold(
          title: AppStrings.settingsTitle,
          backgroundAsset: AppAssets.homeBackground,
          onBack: () {
            gameState.audio.playButtonTap();
            Navigator.of(context).pop();
          },
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Sound controls
                    CartoonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.music_note_rounded,
                                color: AppColors.turquoiseDark,
                                size: 26,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppStrings.soundSection,
                                style: AppTextStyles.heading(fontSize: 22),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _ToggleRow(
                            icon: Icons.library_music_rounded,
                            label: AppStrings.musicLabel,
                            value: s.musicEnabled,
                            onChanged: gameState.setMusicEnabled,
                          ),
                          if (s.musicEnabled)
                            Slider(
                              value: s.musicVolume,
                              onChanged: gameState.setMusicVolume,
                            ),
                          const SizedBox(height: 8),
                          _ToggleRow(
                            icon: Icons.volume_up_rounded,
                            label: AppStrings.sfxLabel,
                            value: s.sfxEnabled,
                            onChanged: gameState.setSfxEnabled,
                          ),
                          if (s.sfxEnabled)
                            Slider(
                              value: s.sfxVolume,
                              onChanged: gameState.setSfxVolume,
                            ),
                          const SizedBox(height: 12),
                          CartoonButton(
                            label: 'Test Happy Sound',
                            icon: Icons.auto_awesome_rounded,
                            topColor: AppColors.saffronLight,
                            baseColor: AppColors.saffron,
                            depthColor: AppColors.saffronDark,
                            textColor: AppColors.warmInk,
                            height: 48,
                            fontSize: 17,
                            expand: true,
                            onPressed: () {
                              gameState.ensureMusicRunning();
                              gameState.audio.playStartChime();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Comfort & Motion
                    CartoonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.spa_rounded,
                                color: AppColors.oliveDark,
                                size: 26,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppStrings.experienceSection,
                                style: AppTextStyles.heading(fontSize: 22),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _ToggleRow(
                            icon: Icons.motion_photos_paused_rounded,
                            label: AppStrings.reducedMotionLabel,
                            subtitle: AppStrings.reducedMotionDesc,
                            value: s.reducedMotion,
                            onChanged: gameState.setReducedMotion,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Child-Friendly Promise
                    CartoonCard(
                      backgroundColor:
                          AppColors.turquoiseLight.withValues(alpha: 0.22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.verified_user_rounded,
                                color: AppColors.oliveDark,
                                size: 26,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppStrings.safetyTitle,
                                style: AppTextStyles.heading(fontSize: 22),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const KilimDivider(height: 10),
                          const SizedBox(height: 10),
                          Text(
                            AppStrings.safetyPoints,
                            style: AppTextStyles.body(
                              fontSize: 15,
                              color: AppColors.warmInk,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            AppStrings.versionLabel,
                            style: AppTextStyles.label(
                              fontSize: 13,
                              color: AppColors.warmInkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.warmInkSoft, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.label(fontSize: 16)),
              if (subtitle != null)
                Text(subtitle!, style: AppTextStyles.body(fontSize: 13)),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}
