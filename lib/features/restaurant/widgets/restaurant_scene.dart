import 'package:material_ui/material_ui.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../game/restaurant_layout.dart';
import '../../../models/chef_character_config.dart';
import '../../../models/restaurant_station.dart';
import '../../../shared/widgets/cartoon_card.dart';
import '../../../shared/widgets/kurdish_chef_avatar.dart';
import '../../../shared/widgets/station_badge_painter.dart';
import 'ambient_steam_layer.dart';
import 'station_hotspot.dart';

/// Interactive 2D Kurdish restaurant & open kitchen scene for Phase 3.
/// Features:
/// - Custom illustrated background (`restaurant_interior.jpg`)
/// - 9 interactive kitchen & dining hotspots with steam and lantern glows
/// - The player's customized Phase 2 `KurdishChefAvatar` smoothly walking to tapped stations
/// - Interactive Morning Sun / Golden Sunset / Lantern Night ambiance lighting toggle
class RestaurantScene extends StatefulWidget {
  const RestaurantScene({
    super.key,
    required this.characterConfig,
    required this.lighting,
    required this.animate,
    required this.onCycleLighting,
    required this.onSelectStation,
    required this.onRingBell,
  });

  final ChefCharacterConfig characterConfig;
  final RestaurantLighting lighting;
  final bool animate;
  final VoidCallback onCycleLighting;
  final ValueChanged<RestaurantStation> onSelectStation;
  final VoidCallback onRingBell;

  @override
  State<RestaurantScene> createState() => _RestaurantSceneState();
}

class _RestaurantSceneState extends State<RestaurantScene> {
  StationZone? _zoneFilter;
  RestaurantStation _activeStation = RestaurantLayout.stations.first;
  int _chefCelebrate = 0;

  void _visitStation(RestaurantStation station) {
    setState(() {
      _activeStation = station;
      _chefCelebrate++;
    });
    if (station.kind == StationKind.servingCounter) {
      widget.onRingBell();
    }
    widget.onSelectStation(station);
  }

  Color _lightingTint(RestaurantLighting mode) => switch (mode) {
        RestaurantLighting.morning => Colors.transparent,
        RestaurantLighting.sunset =>
          const Color(0xFFFF8F3D).withValues(alpha: 0.22),
        RestaurantLighting.evening =>
          const Color(0xFF1F234A).withValues(alpha: 0.36),
      };

  IconData _lightingIcon(RestaurantLighting mode) => switch (mode) {
        RestaurantLighting.morning => Icons.wb_sunny_rounded,
        RestaurantLighting.sunset => Icons.wb_twilight_rounded,
        RestaurantLighting.evening => Icons.nights_stay_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final visibleStations = _zoneFilter == null
        ? RestaurantLayout.stations
        : RestaurantLayout.byZone(_zoneFilter!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Scene toolbar: Zone filter pills + interactive Time-of-Day button
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ZonePill(
                  label: 'All Areas',
                  selected: _zoneFilter == null,
                  onTap: () => setState(() => _zoneFilter = null),
                ),
                for (final zone in StationZone.values)
                  _ZonePill(
                    label: zone.label,
                    selected: _zoneFilter == zone,
                    onTap: () => setState(() => _zoneFilter = zone),
                  ),
              ],
            ),
            GestureDetector(
              onTap: widget.onCycleLighting,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: switch (widget.lighting) {
                      RestaurantLighting.morning => AppColors.saffronLight,
                      RestaurantLighting.sunset => const Color(0xFFFFAD70),
                      RestaurantLighting.evening => const Color(0xFF474E87),
                    },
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
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _lightingIcon(widget.lighting),
                        size: 18,
                        color: widget.lighting == RestaurantLighting.evening
                            ? AppColors.saffronLight
                            : AppColors.warmInk,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        widget.lighting.label,
                        style: AppTextStyles.label(
                          fontSize: 13.5,
                          color: widget.lighting == RestaurantLighting.evening
                              ? AppColors.white
                              : AppColors.warmInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Main interactive 2D restaurant & kitchen canvas
        CartoonCard(
          padding: const EdgeInsets.all(10),
          borderRadius: 26,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final isCompact = w < 620;
                final sceneH = (w / (16 / 9)).clamp(250.0, 560.0);
                final chefSize = (sceneH * 0.34).clamp(96.0, 175.0);

                return SizedBox(
                  width: w,
                  height: sceneH,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // 1. Custom illustrated Kurdish restaurant interior
                      Image.asset(
                        AppAssets.restaurantInterior,
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      ),

                      // 2. Smooth Morning / Sunset / Lantern Night ambient tint
                      IgnorePointer(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 420),
                          color: _lightingTint(widget.lighting),
                        ),
                      ),

                      // 3. Soft steam puffs & pulsing brass lantern halos
                      AmbientSteamLayer(
                        animate: widget.animate,
                        lighting: widget.lighting,
                        stations: visibleStations,
                      ),

                      // 4. Zone signage chips in the room
                      Positioned(
                        left: 10,
                        top: 10,
                        child: _SceneCornerTag(
                          label: 'Open Kitchen',
                          sub: 'چێشتخانە',
                          color: AppColors.terracotta,
                        ),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: _SceneCornerTag(
                          label: 'Dining Hall',
                          sub: 'ساڵۆن',
                          color: AppColors.turquoiseDark,
                        ),
                      ),

                      // 5. Player's customized animated chef smoothly walking to stations
                      AnimatedPositioned(
                        duration: Duration(
                          milliseconds: widget.animate ? 540 : 120,
                        ),
                        curve: Curves.easeInOutCubic,
                        left: (_activeStation.chefStandX * w - chefSize * 0.43)
                            .clamp(6.0, w - chefSize * 0.86 - 6.0),
                        top: (_activeStation.chefStandY * sceneH -
                                chefSize * 0.72)
                            .clamp(40.0, sceneH - chefSize - 6.0),
                        child: IgnorePointer(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.cream.withValues(alpha: 0.94),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.warmInk,
                                    width: 1.6,
                                  ),
                                ),
                                child: Text(
                                  widget.characterConfig.chefName,
                                  style: AppTextStyles.label(fontSize: 10.5),
                                ),
                              ),
                              KurdishChefAvatar(
                                config: widget.characterConfig,
                                animate: widget.animate,
                                size: chefSize,
                                celebrateTrigger: _chefCelebrate,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // 6. Interactive station hotspots
                      for (final station in visibleStations)
                        Positioned(
                          left: (station.normX * w - (isCompact ? 34 : 46))
                              .clamp(4.0, w - (isCompact ? 76 : 104)),
                          top: (station.normY * sceneH - (isCompact ? 34 : 40))
                              .clamp(42.0, sceneH - (isCompact ? 74 : 84)),
                          child: StationHotspot(
                            station: station,
                            selected: _activeStation.id == station.id,
                            compact: isCompact,
                            onTap: () => _visitStation(station),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Child-friendly quick station explorer strip (easy large tap targets on mobile)
        CartoonCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore Every Corner (${visibleStations.length})',
                style: AppTextStyles.label(fontSize: 14.5),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: visibleStations.map((station) {
                  final isSelected = _activeStation.id == station.id;
                  return GestureDetector(
                    onTap: () => _visitStation(station),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.saffronLight
                              : AppColors.parchment,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.oliveDark
                                : AppColors.warmInk,
                            width: isSelected ? 2.6 : 2.0,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            StationBadgeIcon(kind: station.kind, size: 22),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                station.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.label(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ZonePill extends StatelessWidget {
  const _ZonePill({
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
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.turquoise : AppColors.cream,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.warmInk, width: 2.2),
            boxShadow: [
              BoxShadow(
                color: AppColors.warmInk.withValues(alpha: 0.24),
                offset: const Offset(0, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Text(
            label,
            style: AppTextStyles.label(
              fontSize: 13.5,
              color: selected ? AppColors.white : AppColors.warmInk,
            ),
          ),
        ),
      ),
    );
  }
}

class _SceneCornerTag extends StatelessWidget {
  const _SceneCornerTag({
    required this.label,
    required this.sub,
    required this.color,
  });

  final String label;
  final String sub;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cream, width: 1.6),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.label(fontSize: 11.5, color: AppColors.white),
          ),
          Text(
            sub,
            style: AppTextStyles.body(
              fontSize: 10,
              color: AppColors.saffronLight,
            ),
          ),
        ],
      ),
    );
  }
}
