import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/cooking_recipe.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_button.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';
import '../../shared/widgets/cooking_art_painter.dart';
import '../../shared/widgets/kurdish_chef_avatar.dart';
import '../../shared/widgets/resource_pill.dart';
import 'widgets/cooking_celebration_overlay.dart';
import 'widgets/step_progress_bar.dart';

/// Interactive Phase 4 Kurdish Cooking Studio.
/// Walks children safely through 4 joyful tactile steps for Dolma, Sweet Çay, or Kebab,
/// awards real persisted coins (+ bonus stars), and celebrates with custom dish art.
class CookingScreen extends StatefulWidget {
  const CookingScreen({
    super.key,
    required this.gameState,
    required this.recipe,
  });

  final GameStateService gameState;
  final CookingRecipe recipe;

  @override
  State<CookingScreen> createState() => _CookingScreenState();
}

class _CookingScreenState extends State<CookingScreen>
    with SingleTickerProviderStateMixin {
  int _stepIndex = 0;
  int _tapsDone = 0;
  bool _completed = false;
  int _coinsEarned = 0;
  int _starsEarned = 0;
  int _chefCelebrate = 0;
  late final AnimationController _bounceController;

  CookingStepSpec get _step => widget.recipe.steps[_stepIndex];

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void _playStepSfx(CookingSfxKind kind) {
    final audio = widget.gameState.audio;
    switch (kind) {
      case CookingSfxKind.chop:
        audio.playChop();
        break;
      case CookingSfxKind.stir:
        audio.playStir();
        break;
      case CookingSfxKind.sizzle:
        audio.playSizzle();
        break;
      case CookingSfxKind.pour:
        audio.playPour();
        break;
      case CookingSfxKind.sparkle:
        audio.playSparkle();
        break;
    }
  }

  Future<void> _performAction() async {
    if (_completed) return;
    _playStepSfx(_step.sfx);
    _bounceController.forward(from: 0);

    final nextTaps = _tapsDone + 1;
    if (nextTaps < _step.targetTaps) {
      setState(() {
        _tapsDone = nextTaps;
        _chefCelebrate++;
      });
      return;
    }

    // Step completed!
    if (_stepIndex < widget.recipe.steps.length - 1) {
      widget.gameState.audio.playSparkle();
      setState(() {
        _stepIndex++;
        _tapsDone = 0;
        _chefCelebrate++;
      });
      return;
    }

    // Whole Kurdish dish completed!
    final reward = await widget.gameState.recordDishCooked(widget.recipe);
    if (!mounted) return;
    setState(() {
      _tapsDone = nextTaps;
      _completed = true;
      _coinsEarned = reward.coinsEarned;
      _starsEarned = reward.starsEarned;
      _chefCelebrate++;
    });
  }

  void _cookAgain() {
    widget.gameState.audio.playButtonTap();
    setState(() {
      _stepIndex = 0;
      _tapsDone = 0;
      _completed = false;
      _coinsEarned = 0;
      _starsEarned = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.gameState,
      builder: (context, _) {
        final animate = !widget.gameState.settings.reducedMotion;
        final stepProgress = (_tapsDone / _step.targetTaps).clamp(0.0, 1.0);
        final nextItemLabel = _tapsDone < _step.itemLabels.length
            ? _step.itemLabels[_tapsDone]
            : _step.actionLabel;

        return CartoonScaffold(
          title: '${widget.recipe.name} • ${widget.recipe.kurdishName}',
          backgroundAsset: AppAssets.restaurantInterior,
          onBack: () {
            widget.gameState.audio.playButtonTap();
            Navigator.of(context).pop();
          },
          trailing: ResourcePill(
            leading: Image.asset(AppAssets.iconCoin, width: 24, height: 24),
            value: '${widget.gameState.progress.coins}',
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: _completed
                    ? CookingCelebrationCard(
                        recipe: widget.recipe,
                        coinsEarned: _coinsEarned,
                        starsEarned: _starsEarned,
                        onCookAgain: _cookAgain,
                        onDone: () {
                          widget.gameState.audio.playButtonTap();
                          Navigator.of(context).pop();
                        },
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          StepProgressBar(
                            steps: widget.recipe.steps,
                            currentIndex: _stepIndex,
                          ),
                          const SizedBox(height: 16),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isWide = constraints.maxWidth >= 740;
                              final stageCard = CartoonCard(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  children: [
                                    Text(
                                      _step.title,
                                      style:
                                          AppTextStyles.heading(fontSize: 24),
                                    ),
                                    Text(
                                      _step.kurdishTitle,
                                      style: AppTextStyles.label(
                                        fontSize: 15,
                                        color: AppColors.turquoiseDark,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    // Interactive tap zone on the cartoon cooking art
                                    GestureDetector(
                                      onTap: _performAction,
                                      child: MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: Container(
                                          height: isWide ? 270 : 225,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            gradient: RadialGradient(
                                              colors: [
                                                AppColors.cream,
                                                AppColors.saffronLight
                                                    .withValues(alpha: 0.35),
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            border: Border.all(
                                              color: AppColors.warmInk
                                                  .withValues(alpha: 0.25),
                                              width: 2.2,
                                            ),
                                          ),
                                          child: AnimatedBuilder(
                                            animation: _bounceController,
                                            builder: (context, _) {
                                              return CookingStageArt(
                                                dishId: widget.recipe.dishId,
                                                kind: _step.kind,
                                                stepProgress: stepProgress,
                                                tapsDone: _tapsDone,
                                                totalTaps: _step.targetTaps,
                                                bounceValue:
                                                    _bounceController.value,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    // Step progress bar
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: LinearProgressIndicator(
                                        value: stepProgress,
                                        minHeight: 16,
                                        backgroundColor: AppColors.sand,
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                          AppColors.olive,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '$_tapsDone / ${_step.targetTaps} • Next: $nextItemLabel',
                                      style: AppTextStyles.label(fontSize: 13.5),
                                    ),
                                    const SizedBox(height: 14),
                                    CartoonButton(
                                      label: _step.actionLabel,
                                      icon: Icons.touch_app_rounded,
                                      topColor: AppColors.oliveLight,
                                      baseColor: AppColors.olive,
                                      depthColor: AppColors.oliveDark,
                                      height: 58,
                                      fontSize: 20,
                                      expand: true,
                                      onPressed: _performAction,
                                    ),
                                  ],
                                ),
                              );

                              final helperCard = CartoonCard(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    KurdishChefAvatar(
                                      config: widget.gameState.characterConfig,
                                      animate: animate,
                                      size: isWide ? 190 : 135,
                                      celebrateTrigger: _chefCelebrate,
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: AppColors.parchment,
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: AppColors.warmInk,
                                          width: 2,
                                        ),
                                      ),
                                      child: Text(
                                        _step.instruction,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles.body(
                                          fontSize: 14.5,
                                          color: AppColors.warmInk,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: [
                                        for (int i = 0;
                                            i < _step.itemLabels.length;
                                            i++)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 9,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: i < _tapsDone
                                                  ? AppColors.olive
                                                  : AppColors.cream,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: AppColors.warmInk,
                                                width: 1.6,
                                              ),
                                            ),
                                            child: Text(
                                              _step.itemLabels[i],
                                              style: AppTextStyles.label(
                                                fontSize: 11.5,
                                                color: i < _tapsDone
                                                    ? AppColors.white
                                                    : AppColors.warmInk,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              );

                              if (isWide) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(flex: 6, child: stageCard),
                                    const SizedBox(width: 18),
                                    Expanded(flex: 4, child: helperCard),
                                  ],
                                );
                              }
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  stageCard,
                                  const SizedBox(height: 14),
                                  helperCard,
                                ],
                              );
                            },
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
