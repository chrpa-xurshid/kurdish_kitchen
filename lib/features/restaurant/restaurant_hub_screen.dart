import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../game/cooking_recipes.dart';
import '../../game/game_phase.dart';
import '../../game/starter_catalog.dart';
import '../../models/cooking_recipe.dart';
import '../../models/dish_item.dart';
import '../../models/restaurant_station.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_button.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';
import '../../shared/widgets/cooking_art_painter.dart';
import '../../shared/widgets/kurdish_pattern_painter.dart';
import '../../shared/widgets/resource_pill.dart';
import 'widgets/restaurant_scene.dart';
import 'widgets/station_detail_sheet.dart';

/// Top view switcher inside the Restaurant Hub.
enum _HubSection {
  scene('Restaurant', Icons.storefront_rounded),
  menu('Menu Preview', Icons.restaurant_menu_rounded),
  roadmap('Roadmap', Icons.map_rounded);

  const _HubSection(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Phase 3 Restaurant Hub: brings together the live interactive 2D Kurdish restaurant
/// and kitchen scene, starter dish previews, and the 8-phase Adventure Roadmap.
class RestaurantHubScreen extends StatefulWidget {
  const RestaurantHubScreen({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  State<RestaurantHubScreen> createState() => _RestaurantHubScreenState();
}

class _RestaurantHubScreenState extends State<RestaurantHubScreen> {
  _HubSection _section = _HubSection.scene;

  void _openCooking(BuildContext context, CookingRecipe recipe) {
    widget.gameState.audio.playStartChime();
    Navigator.of(context).pushNamed(AppRouter.cooking, arguments: recipe);
  }

  void _openDishSheet(BuildContext context, DishItem dish) {
    widget.gameState.audio.playButtonTap();
    final recipe = CookingRecipes.byDishId(dish.id);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _DishDetailSheet(
        dish: dish,
        onCookNow: recipe != null
            ? () {
                Navigator.of(ctx).pop();
                _openCooking(context, recipe);
              }
            : null,
        onClose: () {
          widget.gameState.audio.playButtonTap();
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  void _openStationSheet(BuildContext context, RestaurantStation station) {
    widget.gameState.audio.playButtonTap();
    final recipe = CookingRecipes.byDishId(station.linkedDishId);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => StationDetailSheet(
        station: station,
        cookButtonLabel: recipe != null ? 'Cook ${recipe.name}!' : null,
        onCookNow: recipe != null
            ? () {
                Navigator.of(ctx).pop();
                _openCooking(context, recipe);
              }
            : null,
        onRingBell: station.kind == StationKind.servingCounter
            ? () {
                widget.gameState.audio.playBell();
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.saffron,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: const BorderSide(
                        color: AppColors.warmInk,
                        width: 2.2,
                      ),
                    ),
                    content: Text(
                      'Ding-ding! Order bell is ready for Phase 5 guests!',
                      style: AppTextStyles.label(
                        fontSize: 15,
                        color: AppColors.warmInk,
                      ),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            : null,
        onClose: () {
          widget.gameState.audio.playButtonTap();
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.gameState,
      builder: (context, _) {
        final animate = !widget.gameState.settings.reducedMotion;

        return CartoonScaffold(
          title: AppStrings.restaurantTitle,
          backgroundAsset: AppAssets.restaurantInterior,
          onBack: () {
            widget.gameState.audio.playButtonTap();
            Navigator.of(context).pop();
          },
          trailing: ResourcePill(
            leading: Image.asset(
              AppAssets.iconCoin,
              width: 24,
              height: 24,
            ),
            value: '${widget.gameState.progress.coins}',
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Friendly section switcher bar
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        for (final tab in _HubSection.values)
                          _HubTabPill(
                            section: tab,
                            selected: _section == tab,
                            onTap: () {
                              widget.gameState.audio.playButtonTap();
                              setState(() => _section = tab);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    if (_section == _HubSection.scene) ...[
                      CartoonCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Text(
                          AppStrings.restaurantSubtitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body(fontSize: 14.5),
                        ),
                      ),
                      const SizedBox(height: 14),
                      RestaurantScene(
                        characterConfig: widget.gameState.characterConfig,
                        lighting: widget.gameState.lighting,
                        animate: animate,
                        onCycleLighting: widget.gameState.cycleLighting,
                        onSelectStation: (station) =>
                            _openStationSheet(context, station),
                        onRingBell: () =>
                            widget.gameState.audio.playStartChime(),
                      ),
                    ] else if (_section == _HubSection.menu) ...[
                      Text(
                        AppStrings.starterMenuTitle,
                        style: AppTextStyles.heading(fontSize: 24),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Tap any Kurdish dish to preview its ingredients and cozy cooking steps.',
                        style: AppTextStyles.body(),
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cols = constraints.maxWidth >= 820
                              ? 4
                              : constraints.maxWidth >= 520
                                  ? 2
                                  : 1;
                          const spacing = 14.0;
                          final cardW =
                              (constraints.maxWidth - (cols - 1) * spacing) /
                                  cols;

                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: StarterCatalog.dishes.map((dish) {
                              return SizedBox(
                                width: cardW,
                                child: _DishPreviewCard(
                                  dish: dish,
                                  onTap: () => _openDishSheet(context, dish),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ] else ...[
                      Text(
                        AppStrings.roadmapTitle,
                        style: AppTextStyles.heading(fontSize: 24),
                      ),
                      const SizedBox(height: 12),
                      CartoonCard(
                        child: Column(
                          children: [
                            for (int i = 0;
                                i < StarterCatalog.roadmap.length;
                                i++)
                              _RoadmapTile(
                                phase: StarterCatalog.roadmap[i],
                                isLast: i == StarterCatalog.roadmap.length - 1,
                              ),
                          ],
                        ),
                      ),
                    ],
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

class _HubTabPill extends StatelessWidget {
  const _HubTabPill({
    required this.section,
    required this.selected,
    required this.onTap,
  });

  final _HubSection section;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.olive : AppColors.cream,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.warmInk, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.warmInk.withValues(alpha: 0.25),
                offset: const Offset(0, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                section.icon,
                size: 19,
                color: selected ? AppColors.white : AppColors.warmInk,
              ),
              const SizedBox(width: 8),
              Text(
                section.label,
                style: AppTextStyles.label(
                  fontSize: 14.5,
                  color: selected ? AppColors.white : AppColors.warmInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DishPreviewCard extends StatelessWidget {
  const _DishPreviewCard({required this.dish, required this.onTap});

  final DishItem dish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final playable = CookingRecipes.byDishId(dish.id) != null;
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: CartoonCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Container(
                height: 108,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: playable
                      ? AppColors.saffronLight.withValues(alpha: 0.35)
                      : AppColors.sand.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.warmInk.withValues(alpha: 0.16),
                    width: 2,
                  ),
                ),
                child: dish.imageAsset != null
                    ? Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          dish.imageAsset!,
                          fit: BoxFit.contain,
                        ),
                      )
                    : dish.id == 'kebab'
                        ? const KebabPlatterArt(size: 108)
                        : Icon(
                            Icons.restaurant_rounded,
                            size: 46,
                            color: AppColors.warmInkSoft.withValues(alpha: 0.65),
                          ),
              ),
              const SizedBox(height: 10),
              Text(
                dish.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.label(fontSize: 16),
              ),
              const SizedBox(height: 2),
              Text(
                dish.kurdishName,
                style: AppTextStyles.body(
                  fontSize: 13,
                  color: AppColors.turquoiseDark,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: playable ? AppColors.olive : AppColors.sand,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.warmInk, width: 1.8),
                ),
                child: Text(
                  playable
                      ? 'Cook • +${dish.coinReward} coins'
                      : 'Phase ${dish.unlockPhase}',
                  style: AppTextStyles.label(
                    fontSize: 12,
                    color: playable ? AppColors.white : AppColors.warmInk,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DishDetailSheet extends StatelessWidget {
  const _DishDetailSheet({
    required this.dish,
    required this.onClose,
    this.onCookNow,
  });

  final DishItem dish;
  final VoidCallback onClose;
  final VoidCallback? onCookNow;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: CartoonCard(
              padding: const EdgeInsets.all(22),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (dish.imageAsset != null)
                      SizedBox(
                        height: 130,
                        child: Image.asset(
                          dish.imageAsset!,
                          fit: BoxFit.contain,
                        ),
                      )
                    else if (dish.id == 'kebab')
                      const KebabPlatterArt(size: 150)
                    else
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.sand,
                          border:
                              Border.all(color: AppColors.warmInk, width: 2.5),
                        ),
                        child: const Icon(
                          Icons.restaurant_menu_rounded,
                          size: 44,
                          color: AppColors.warmInkSoft,
                        ),
                      ),
                    const SizedBox(height: 10),
                    Text(
                      dish.name,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading(fontSize: 26),
                    ),
                    Text(
                      dish.kurdishName,
                      style: AppTextStyles.label(
                        fontSize: 15,
                        color: AppColors.turquoiseDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dish.description,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(),
                    ),
                    const SizedBox(height: 14),
                    const KilimDivider(height: 10),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        onCookNow != null
                            ? 'Cooking Steps (Ready to Cook!):'
                            : 'Planned Cooking Steps (Phase ${dish.unlockPhase}):',
                        style: AppTextStyles.label(fontSize: 15),
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (int i = 0; i < dish.prepSteps.length; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.saffron,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.warmInk,
                                  width: 1.8,
                                ),
                              ),
                              child: Text(
                                '${i + 1}',
                                style: AppTextStyles.label(fontSize: 12),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                dish.prepSteps[i],
                                style: AppTextStyles.body(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 18),
                    if (onCookNow != null) ...[
                      CartoonButton(
                        label: 'Cook Now!',
                        icon: Icons.soup_kitchen_rounded,
                        topColor: AppColors.oliveLight,
                        baseColor: AppColors.olive,
                        depthColor: AppColors.oliveDark,
                        height: 54,
                        fontSize: 19,
                        expand: true,
                        onPressed: onCookNow!,
                      ),
                      const SizedBox(height: 10),
                    ],
                    CartoonButton(
                      label: 'Got It!',
                      icon: Icons.check_rounded,
                      topColor: AppColors.turquoiseLight,
                      baseColor: AppColors.turquoise,
                      depthColor: AppColors.turquoiseDark,
                      height: 50,
                      fontSize: 17,
                      expand: true,
                      onPressed: onClose,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoadmapTile extends StatelessWidget {
  const _RoadmapTile({required this.phase, required this.isLast});

  final GamePhase phase;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isActive = phase.status == PhaseStatus.active;
    final isDone = phase.status == PhaseStatus.completed;
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDone
                  ? AppColors.turquoise
                  : isActive
                      ? AppColors.olive
                      : AppColors.sand,
              border: Border.all(color: AppColors.warmInk, width: 2.2),
            ),
            child: isDone
                ? const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: AppColors.white,
                  )
                : Text(
                    '${phase.number}',
                    style: AppTextStyles.hudNumber(
                      fontSize: 16,
                      color: isActive ? AppColors.white : AppColors.warmInk,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        phase.title,
                        style: AppTextStyles.label(fontSize: 15),
                      ),
                    ),
                    if (isDone) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.turquoise,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'DONE',
                          style: AppTextStyles.label(
                            fontSize: 10,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ] else if (isActive) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.olive,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'CURRENT',
                          style: AppTextStyles.label(
                            fontSize: 10,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  phase.summary,
                  style: AppTextStyles.body(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
