import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive.dart';
import '../../models/chef_character_config.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/animated_logo.dart';
import '../../shared/widgets/floating_particles.dart';
import 'widgets/chef_mascot_stage.dart';
import 'widgets/home_hud.dart';
import 'widgets/home_menu_panel.dart';

/// Responsive Phase 1 Home Screen styled like a commercial 2D cartoon cooking game.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.gameState});

  final GameStateService gameState;

  void _navigate(BuildContext context, String route, {bool isPlay = false}) {
    gameState.ensureMusicRunning();
    if (isPlay) {
      gameState.audio.playStartChime();
    } else {
      gameState.audio.playButtonTap();
    }
    Navigator.of(context).pushNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameState,
      builder: (context, _) {
        final animate = !gameState.settings.reducedMotion;

        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Illustrated Zagros Courtyard Background
              Image.asset(
                AppAssets.homeBackground,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),

              // 2. Subtle atmospheric warmth gradient for effortless readability
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.warmInk.withValues(alpha: 0.22),
                      Colors.transparent,
                      AppColors.warmInk.withValues(alpha: 0.28),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),

              // 3. Gentle sunlit floating sparkles
              FloatingParticles(enabled: animate, count: 16),

              // 4. Foreground Responsive HUD + Stage + Controls
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                      child: HomeHud(
                        gameState: gameState,
                        onOpenSettings: () =>
                            _navigate(context, AppRouter.settings),
                      ),
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide =
                              constraints.maxWidth >= Responsive.desktopBreakpoint;
                          final isMedium =
                              constraints.maxWidth >= 740 && !isWide;

                          if (isWide || isMedium) {
                            return _WideHomeLayout(
                              animate: animate,
                              maxHeight: constraints.maxHeight,
                              useCustomAvatar: gameState.useCustomAvatarOnHome,
                              characterConfig: gameState.characterConfig,
                              onTapChef: () {
                                gameState.ensureMusicRunning();
                                gameState.audio.playSparkle();
                              },
                              onPlay: () => _navigate(
                                context,
                                AppRouter.restaurant,
                                isPlay: true,
                              ),
                              onWardrobe: () =>
                                  _navigate(context, AppRouter.wardrobe),
                              onShop: () => _navigate(context, AppRouter.shop),
                              onSettings: () =>
                                  _navigate(context, AppRouter.settings),
                            );
                          }

                          return _CompactHomeLayout(
                            animate: animate,
                            maxHeight: constraints.maxHeight,
                            useCustomAvatar: gameState.useCustomAvatarOnHome,
                            characterConfig: gameState.characterConfig,
                            onTapChef: () {
                              gameState.ensureMusicRunning();
                              gameState.audio.playSparkle();
                            },
                            onPlay: () => _navigate(
                              context,
                              AppRouter.restaurant,
                              isPlay: true,
                            ),
                            onWardrobe: () =>
                                _navigate(context, AppRouter.wardrobe),
                            onShop: () => _navigate(context, AppRouter.shop),
                            onSettings: () =>
                                _navigate(context, AppRouter.settings),
                          );
                        },
                      ),
                    ),
                    // Subtle child-safe footer pill
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10, top: 2),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warmInk.withValues(alpha: 0.62),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          '${AppStrings.versionLabel} • Kid-Safe • No Ads',
                          style: AppTextStyles.label(
                            fontSize: 12,
                            color: AppColors.cream,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WideHomeLayout extends StatelessWidget {
  const _WideHomeLayout({
    required this.animate,
    required this.maxHeight,
    required this.useCustomAvatar,
    required this.characterConfig,
    required this.onTapChef,
    required this.onPlay,
    required this.onWardrobe,
    required this.onShop,
    required this.onSettings,
  });

  final bool animate;
  final double maxHeight;
  final bool useCustomAvatar;
  final ChefCharacterConfig characterConfig;
  final VoidCallback onTapChef;
  final VoidCallback onPlay;
  final VoidCallback onWardrobe;
  final VoidCallback onShop;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final chefHeight = (maxHeight * 0.72).clamp(240.0, 440.0);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 5,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedGameLogo(animate: animate),
                    const SizedBox(height: 18),
                    HomeMenuPanel(
                      maxWidth: 380,
                      onPlay: onPlay,
                      onWardrobe: onWardrobe,
                      onShop: onShop,
                      onSettings: onSettings,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 28),
              Flexible(
                flex: 5,
                child: ChefMascotStage(
                  animate: animate,
                  maxHeight: chefHeight,
                  useCustomAvatar: useCustomAvatar,
                  characterConfig: characterConfig,
                  onTapChef: onTapChef,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactHomeLayout extends StatelessWidget {
  const _CompactHomeLayout({
    required this.animate,
    required this.maxHeight,
    required this.useCustomAvatar,
    required this.characterConfig,
    required this.onTapChef,
    required this.onPlay,
    required this.onWardrobe,
    required this.onShop,
    required this.onSettings,
  });

  final bool animate;
  final double maxHeight;
  final bool useCustomAvatar;
  final ChefCharacterConfig characterConfig;
  final VoidCallback onTapChef;
  final VoidCallback onPlay;
  final VoidCallback onWardrobe;
  final VoidCallback onShop;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final chefHeight = (maxHeight * 0.34).clamp(170.0, 270.0);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedGameLogo(animate: animate, compact: true),
            const SizedBox(height: 8),
            ChefMascotStage(
              animate: animate,
              maxHeight: chefHeight,
              useCustomAvatar: useCustomAvatar,
              characterConfig: characterConfig,
              onTapChef: onTapChef,
            ),
            const SizedBox(height: 14),
            HomeMenuPanel(
              maxWidth: 350,
              onPlay: onPlay,
              onWardrobe: onWardrobe,
              onShop: onShop,
              onSettings: onSettings,
            ),
          ],
        ),
      ),
    );
  }
}
