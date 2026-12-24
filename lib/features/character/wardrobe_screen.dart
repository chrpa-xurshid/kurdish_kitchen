import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../game/character_catalog.dart';
import '../../models/chef_character_config.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';
import 'widgets/character_stage.dart';
import 'widgets/customization_panel.dart';

/// Phase 2 Chef Wardrobe Studio: full live Kurdish clothing & character customization.
class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  late ChefCharacterConfig _draftConfig;
  int _celebrateTrigger = 0;

  @override
  void initState() {
    super.initState();
    _draftConfig = widget.gameState.characterConfig;
  }

  void _updateDraft(ChefCharacterConfig next) {
    setState(() {
      _draftConfig = next;
      _celebrateTrigger++;
    });
    widget.gameState.audio.playButtonTap();
  }

  void _applyPreset(ChefPreset preset) {
    setState(() {
      _draftConfig = preset.config;
      _celebrateTrigger++;
    });
    widget.gameState.audio.playSparkle();
  }

  void _randomize() {
    setState(() {
      _draftConfig = CharacterCatalog.randomize(_draftConfig);
      _celebrateTrigger++;
    });
    widget.gameState.audio.playSparkle();
  }

  Future<void> _saveLook() async {
    await widget.gameState.saveCharacterConfig(
      _draftConfig,
      showOnHome: true,
    );
    setState(() => _celebrateTrigger++);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.olive,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.warmInk, width: 2.2),
        ),
        content: Text(
          '${_draftConfig.chefName} is ready in your Kurdish outfit!',
          style: AppTextStyles.label(fontSize: 15, color: AppColors.white),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.gameState,
      builder: (context, _) {
        final animate = !widget.gameState.settings.reducedMotion;
        final hasUnsaved = _draftConfig != widget.gameState.characterConfig;

        return CartoonScaffold(
          title: AppStrings.wardrobeTitle,
          backgroundAsset: AppAssets.homeBackground,
          onBack: () {
            widget.gameState.audio.playButtonTap();
            Navigator.of(context).pop();
          },
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CartoonCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      child: Text(
                        AppStrings.wardrobeSubtitle,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body(fontSize: 14.5),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 780;

                        final stage = CharacterStage(
                          config: _draftConfig,
                          animate: animate,
                          celebrateTrigger: _celebrateTrigger,
                          hasUnsavedChanges: hasUnsaved,
                          useCustomOnHome:
                              widget.gameState.useCustomAvatarOnHome,
                          onRandomize: _randomize,
                          onSave: _saveLook,
                          onToggleHomeAvatar: (value) {
                            widget.gameState.setUseCustomAvatarOnHome(value);
                          },
                          onTapAvatar: () {
                            setState(() => _celebrateTrigger++);
                            widget.gameState.audio.playSparkle();
                          },
                        );

                        final panel = CustomizationPanel(
                          config: _draftConfig,
                          onChanged: _updateDraft,
                          onPresetApplied: _applyPreset,
                        );

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: stage),
                              const SizedBox(width: 18),
                              Expanded(flex: 6, child: panel),
                            ],
                          );
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            stage,
                            const SizedBox(height: 16),
                            panel,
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
