import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../game/starter_catalog.dart';
import '../../models/outfit_item.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';

/// Phase 1 Wardrobe Preview screen: lets players browse traditional Kurdish outfit
/// color palettes and save their favorite preview while Phase 2 builds full dress-up layers.
class WardrobePreviewScreen extends StatelessWidget {
  const WardrobePreviewScreen({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameState,
      builder: (context, _) {
        final selectedId = gameState.progress.selectedOutfitId;
        final selectedOutfit = StarterCatalog.outfits.firstWhere(
          (o) => o.id == selectedId,
          orElse: () => StarterCatalog.outfits.first,
        );

        return CartoonScaffold(
          title: AppStrings.wardrobeTitle,
          backgroundAsset: AppAssets.homeBackground,
          onBack: () {
            gameState.audio.playButtonTap();
            Navigator.of(context).pop();
          },
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 980),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CartoonCard(
                      child: Text(
                        AppStrings.wardrobeSubtitle,
                        style: AppTextStyles.body(fontSize: 15),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 700;
                        final showcase = CartoonCard(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: selectedOutfit.primaryColor,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: AppColors.warmInk,
                                    width: 2.2,
                                  ),
                                ),
                                child: Text(
                                  selectedOutfit.kurdishTitle,
                                  style: AppTextStyles.label(
                                    fontSize: 14,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                height: 260,
                                width: double.infinity,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedOutfit.primaryColor
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color: AppColors.warmInk.withValues(alpha: 0.2),
                                    width: 2,
                                  ),
                                ),
                                child: Image.asset(
                                  AppAssets.chefMascot,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                selectedOutfit.name,
                                style: AppTextStyles.heading(fontSize: 22),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                selectedOutfit.description,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.body(fontSize: 14),
                              ),
                            ],
                          ),
                        );

                        final grid = Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final outfit in StarterCatalog.outfits)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _OutfitOptionCard(
                                  outfit: outfit,
                                  selected: outfit.id == selectedId,
                                  onSelect: () =>
                                      gameState.selectOutfitPreview(outfit.id),
                                ),
                              ),
                          ],
                        );

                        if (wide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: showcase),
                              const SizedBox(width: 18),
                              Expanded(flex: 5, child: grid),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            showcase,
                            const SizedBox(height: 16),
                            grid,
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

class _OutfitOptionCard extends StatelessWidget {
  const _OutfitOptionCard({
    required this.outfit,
    required this.selected,
    required this.onSelect,
  });

  final OutfitItem outfit;
  final bool selected;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: CartoonCard(
          padding: const EdgeInsets.all(14),
          backgroundColor: selected
              ? AppColors.saffronLight.withValues(alpha: 0.48)
              : AppColors.cream,
          borderColor: selected ? AppColors.oliveDark : AppColors.warmInk,
          borderWidth: selected ? 3.4 : 2.6,
          child: Row(
            children: [
              // Swatch trio showing vest, sash, apron colors
              Row(
                children: [
                  _ColorDot(color: outfit.primaryColor),
                  Transform.translate(
                    offset: const Offset(-6, 0),
                    child: _ColorDot(color: outfit.sashColor),
                  ),
                  Transform.translate(
                    offset: const Offset(-12, 0),
                    child: _ColorDot(color: outfit.apronColor),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      outfit.name,
                      style: AppTextStyles.label(fontSize: 16),
                    ),
                    Text(
                      outfit.kurdishTitle,
                      style: AppTextStyles.body(fontSize: 13),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? AppColors.oliveDark : AppColors.warmInkSoft,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.warmInk, width: 2.2),
      ),
    );
  }
}
