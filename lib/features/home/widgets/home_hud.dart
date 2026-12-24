import 'package:material_ui/material_ui.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/game_state_service.dart';
import '../../../shared/widgets/cartoon_button.dart';
import '../../../shared/widgets/kurdish_pattern_painter.dart';
import '../../../shared/widgets/resource_pill.dart';

/// Top HUD displaying live player coins, stars, level, quick mute, and settings.
class HomeHud extends StatelessWidget {
  const HomeHud({
    super.key,
    required this.gameState,
    required this.onOpenSettings,
  });

  final GameStateService gameState;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final progress = gameState.progress;
    final muted = gameState.settings.isAllMuted;

    return Row(
      children: [
        Flexible(
          child: Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ResourcePill(
                tooltip: 'Coins',
                accentColor: AppColors.saffron,
                leading: Image.asset(
                  AppAssets.iconCoin,
                  width: 26,
                  height: 26,
                  fit: BoxFit.contain,
                ),
                value: '${progress.coins}',
              ),
              ResourcePill(
                tooltip: 'Stars',
                accentColor: AppColors.saffron,
                leading: const SizedBox(
                  width: 22,
                  height: 22,
                  child: CustomPaint(painter: CartoonStarPainter()),
                ),
                value: '${progress.stars}',
              ),
              ResourcePill(
                tooltip: 'Restaurant Level',
                accentColor: AppColors.turquoise,
                leading: const Icon(
                  Icons.storefront_rounded,
                  color: AppColors.turquoiseDark,
                  size: 20,
                ),
                value: 'Lv.${progress.restaurantLevel}',
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CartoonIconButton(
              icon: muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
              tooltip: muted ? 'Unmute Sound' : 'Mute Sound',
              backgroundColor:
                  muted ? AppColors.pomegranateLight : AppColors.cream,
              iconColor: AppColors.warmInk,
              onPressed: () {
                gameState.toggleAllSound();
              },
            ),
            const SizedBox(width: 10),
            CartoonIconButton(
              icon: Icons.settings_rounded,
              tooltip: 'Settings',
              backgroundColor: AppColors.saffronLight,
              iconColor: AppColors.warmInk,
              onPressed: onOpenSettings,
            ),
          ],
        ),
      ],
    );
  }
}
