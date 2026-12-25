import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/restaurant_station.dart';
import '../../../shared/widgets/station_badge_painter.dart';

/// Tactile cartoon pin placed over an interactive kitchen station or dining area.
class StationHotspot extends StatefulWidget {
  const StationHotspot({
    super.key,
    required this.station,
    required this.selected,
    required this.compact,
    required this.onTap,
  });

  final RestaurantStation station;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  State<StationHotspot> createState() => _StationHotspotState();
}

class _StationHotspotState extends State<StationHotspot> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isKitchen = widget.station.zone == StationZone.kitchen;
    final badgeBg = widget.selected
        ? AppColors.saffronLight
        : isKitchen
            ? AppColors.cream
            : AppColors.turquoiseLight.withValues(alpha: 0.96);
    final scale = _pressed ? 0.92 : (_hovered || widget.selected ? 1.08 : 1.0);
    final iconSize = widget.compact ? 28.0 : 32.0;

    return Semantics(
      button: true,
      label: '${widget.station.name} (${widget.station.kurdishName})',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: (_) {
            setState(() => _pressed = false);
            widget.onTap();
          },
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOutBack,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(widget.compact ? 6 : 8),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: widget.selected
                          ? AppColors.oliveDark
                          : AppColors.warmInk,
                      width: widget.selected ? 3.2 : 2.5,
                    ),
                    boxShadow: [
                      if (widget.selected)
                        BoxShadow(
                          color: AppColors.saffron.withValues(alpha: 0.72),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      BoxShadow(
                        color: AppColors.warmInk.withValues(alpha: 0.36),
                        offset: const Offset(0, 4),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: StationBadgeIcon(
                    kind: widget.station.kind,
                    size: iconSize,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: widget.compact ? 7 : 9,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: widget.selected
                        ? AppColors.olive
                        : AppColors.warmInk.withValues(alpha: 0.84),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.cream.withValues(alpha: 0.9),
                      width: 1.3,
                    ),
                  ),
                  child: Text(
                    widget.station.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.label(
                      fontSize: widget.compact ? 10.5 : 11.5,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
