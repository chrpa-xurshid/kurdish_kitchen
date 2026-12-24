import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Compact rounded pill used in HUD bars for coins, stars, and restaurant level.
class ResourcePill extends StatelessWidget {
  const ResourcePill({
    super.key,
    required this.leading,
    required this.value,
    this.accentColor = AppColors.saffron,
    this.tooltip,
  });

  final Widget leading;
  final String value;
  final Color accentColor;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      height: 44,
      padding: const EdgeInsets.only(left: 6, right: 14),
      decoration: BoxDecoration(
        color: AppColors.pillBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.warmInk, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.warmInk.withValues(alpha: 0.35),
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accentColor.withValues(alpha: 0.22),
            ),
            child: leading,
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: AppTextStyles.hudNumber(fontSize: 18),
          ),
        ],
      ),
    );

    if (tooltip == null) return pill;
    return Tooltip(message: tooltip!, child: pill);
  }
}
