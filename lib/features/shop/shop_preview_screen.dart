import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../game/starter_catalog.dart';
import '../../models/shop_item.dart';
import '../../services/game_state_service.dart';
import '../../shared/widgets/cartoon_card.dart';
import '../../shared/widgets/cartoon_scaffold.dart';
import '../../shared/widgets/resource_pill.dart';

/// Phase 1 Shop Preview screen with real working category filtering backed by `ShopItem` models.
/// Purchasing activates in Phase 6 once players earn coins in gameplay.
class ShopPreviewScreen extends StatefulWidget {
  const ShopPreviewScreen({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  State<ShopPreviewScreen> createState() => _ShopPreviewScreenState();
}

class _ShopPreviewScreenState extends State<ShopPreviewScreen> {
  ShopCategory? _selectedCategory;

  IconData _iconForKey(String key) {
    switch (key) {
      case 'table':
        return Icons.table_restaurant_rounded;
      case 'chair':
        return Icons.chair_rounded;
      case 'lantern':
        return Icons.light_rounded;
      case 'rug':
        return Icons.grid_view_rounded;
      case 'oven':
        return Icons.local_fire_department_rounded;
      case 'pot':
        return Icons.soup_kitchen_rounded;
      case 'kebab':
        return Icons.outdoor_grill_rounded;
      case 'kubba':
        return Icons.lunch_dining_rounded;
      case 'arch':
        return Icons.yard_rounded;
      case 'bunting':
        return Icons.celebration_rounded;
      default:
        return Icons.storefront_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _selectedCategory == null
        ? StarterCatalog.shopItems
        : StarterCatalog.shopItems
            .where((item) => item.category == _selectedCategory)
            .toList();

    return ListenableBuilder(
      listenable: widget.gameState,
      builder: (context, _) {
        return CartoonScaffold(
          title: AppStrings.shopTitle,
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
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CartoonCard(
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.saffronLight,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.warmInk,
                                width: 2.2,
                              ),
                            ),
                            child: const Icon(
                              Icons.info_rounded,
                              color: AppColors.warmInk,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              AppStrings.shopSubtitle,
                              style: AppTextStyles.body(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Interactive category filter pills
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChipPill(
                            label: 'All',
                            selected: _selectedCategory == null,
                            onTap: () {
                              widget.gameState.audio.playButtonTap();
                              setState(() => _selectedCategory = null);
                            },
                          ),
                          for (final category in ShopCategory.values) ...[
                            const SizedBox(width: 8),
                            _FilterChipPill(
                              label: category.label,
                              selected: _selectedCategory == category,
                              onTap: () {
                                widget.gameState.audio.playButtonTap();
                                setState(() => _selectedCategory = category);
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cols = constraints.maxWidth >= 820
                            ? 3
                            : constraints.maxWidth >= 520
                                ? 2
                                : 1;
                        final spacing = 14.0;
                        final cardW =
                            (constraints.maxWidth - (cols - 1) * spacing) / cols;

                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: items.map((item) {
                            return SizedBox(
                              width: cardW,
                              child: CartoonCard(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 52,
                                          height: 52,
                                          decoration: BoxDecoration(
                                            color: AppColors.turquoiseLight
                                                .withValues(alpha: 0.35),
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            border: Border.all(
                                              color: AppColors.warmInk,
                                              width: 2.2,
                                            ),
                                          ),
                                          child: Icon(
                                            _iconForKey(item.previewIconKey),
                                            color: AppColors.turquoiseDark,
                                            size: 28,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.name,
                                                style: AppTextStyles.label(
                                                  fontSize: 16,
                                                ),
                                              ),
                                              Text(
                                                item.category.label,
                                                style: AppTextStyles.body(
                                                  fontSize: 12,
                                                  color:
                                                      AppColors.turquoiseDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      item.description,
                                      style: AppTextStyles.body(fontSize: 13.5),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              AppAssets.iconCoin,
                                              width: 22,
                                              height: 22,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              '${item.cost}',
                                              style: AppTextStyles.hudNumber(
                                                fontSize: 17,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.sand,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: Border.all(
                                              color: AppColors.warmInk,
                                              width: 1.8,
                                            ),
                                          ),
                                          child: Text(
                                            'Phase 6',
                                            style: AppTextStyles.label(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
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

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.turquoise : AppColors.cream,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.warmInk, width: 2.3),
            boxShadow: [
              BoxShadow(
                color: AppColors.warmInk.withValues(alpha: 0.25),
                offset: const Offset(0, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Text(
            label,
            style: AppTextStyles.label(
              fontSize: 14,
              color: selected ? AppColors.white : AppColors.warmInk,
            ),
          ),
        ),
      ),
    );
  }
}
