import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../game/starter_catalog.dart';
import '../../../models/dish_item.dart';
import '../../../models/restaurant_station.dart';
import '../../../shared/widgets/cartoon_button.dart';
import '../../../shared/widgets/cartoon_card.dart';
import '../../../shared/widgets/kurdish_pattern_painter.dart';
import '../../../shared/widgets/station_badge_painter.dart';

/// Child-friendly inspector sheet displayed when tapping a station inside the restaurant.
class StationDetailSheet extends StatelessWidget {
  const StationDetailSheet({
    super.key,
    required this.station,
    required this.onClose,
    this.onRingBell,
    this.onCookNow,
    this.cookButtonLabel,
  });

  final RestaurantStation station;
  final VoidCallback onClose;
  final VoidCallback? onRingBell;
  final VoidCallback? onCookNow;
  final String? cookButtonLabel;

  DishItem? get _linkedDish {
    final id = station.linkedDishId;
    if (id == null) return null;
    for (final d in StarterCatalog.dishes) {
      if (d.id == id) return d;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final dish = _linkedDish;
    final isKitchen = station.zone == StationZone.kitchen;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: CartoonCard(
              padding: const EdgeInsets.all(22),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Station icon crest
                    Container(
                      width: 82,
                      height: 82,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isKitchen
                            ? AppColors.saffronLight.withValues(alpha: 0.6)
                            : AppColors.turquoiseLight.withValues(alpha: 0.45),
                        border:
                            Border.all(color: AppColors.warmInk, width: 2.8),
                      ),
                      child: StationBadgeIcon(kind: station.kind, size: 54),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      station.name,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading(fontSize: 25),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      station.kurdishName,
                      style: AppTextStyles.label(
                        fontSize: 16,
                        color: AppColors.turquoiseDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isKitchen
                            ? AppColors.terracotta
                            : AppColors.turquoise,
                        borderRadius: BorderRadius.circular(16),
                        border:
                            Border.all(color: AppColors.warmInk, width: 2.0),
                      ),
                      child: Text(
                        station.readyBadge,
                        style: AppTextStyles.label(
                          fontSize: 12.5,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      station.description,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(fontSize: 15),
                    ),
                    if (dish != null) ...[
                      const SizedBox(height: 14),
                      const KilimDivider(height: 10),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.parchment,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: AppColors.warmInk.withValues(alpha: 0.25),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            if (dish.imageAsset != null)
                              Image.asset(
                                dish.imageAsset!,
                                width: 52,
                                height: 52,
                                fit: BoxFit.contain,
                              )
                            else
                              const Icon(
                                Icons.restaurant_rounded,
                                size: 38,
                                color: AppColors.warmInkSoft,
                              ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Prepares: ${dish.name}',
                                    style: AppTextStyles.label(fontSize: 15),
                                  ),
                                  Text(
                                    'Reward: +${dish.coinReward} coins (Phase ${dish.unlockPhase})',
                                    style: AppTextStyles.body(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    if (onCookNow != null) ...[
                      CartoonButton(
                        label: cookButtonLabel ?? 'Cook Now!',
                        icon: Icons.soup_kitchen_rounded,
                        topColor: AppColors.oliveLight,
                        baseColor: AppColors.olive,
                        depthColor: AppColors.oliveDark,
                        height: 52,
                        fontSize: 18,
                        expand: true,
                        onPressed: onCookNow!,
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (onRingBell != null) ...[
                      CartoonButton(
                        label: 'Ring Service Bell!',
                        icon: Icons.notifications_active_rounded,
                        topColor: AppColors.saffronLight,
                        baseColor: AppColors.saffron,
                        depthColor: AppColors.saffronDark,
                        textColor: AppColors.warmInk,
                        height: 50,
                        fontSize: 17,
                        expand: true,
                        onPressed: onRingBell!,
                      ),
                      const SizedBox(height: 10),
                    ],
                    CartoonButton(
                      label: onCookNow != null ? 'Close' : 'Awesome!',
                      icon: Icons.check_rounded,
                      topColor: onCookNow != null
                          ? AppColors.turquoiseLight
                          : AppColors.oliveLight,
                      baseColor: onCookNow != null
                          ? AppColors.turquoise
                          : AppColors.olive,
                      depthColor: onCookNow != null
                          ? AppColors.turquoiseDark
                          : AppColors.oliveDark,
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
