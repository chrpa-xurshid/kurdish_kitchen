import 'package:material_ui/material_ui.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/cartoon_button.dart';

/// Main Home Screen action panel with large, clear, child-friendly cartoon buttons.
/// Every button triggers real navigation and tactile audio feedback.
class HomeMenuPanel extends StatelessWidget {
  const HomeMenuPanel({
    super.key,
    required this.onPlay,
    required this.onWardrobe,
    required this.onShop,
    required this.onSettings,
    this.maxWidth = 360,
  });

  final VoidCallback onPlay;
  final VoidCallback onWardrobe;
  final VoidCallback onShop;
  final VoidCallback onSettings;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CartoonButton(
            label: AppStrings.play,
            icon: Icons.play_arrow_rounded,
            topColor: AppColors.oliveLight,
            baseColor: AppColors.olive,
            depthColor: AppColors.oliveDark,
            height: 68,
            fontSize: 28,
            borderRadius: 26,
            expand: true,
            onPressed: onPlay,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: CartoonButton(
                  label: AppStrings.wardrobe,
                  icon: Icons.checkroom_rounded,
                  topColor: AppColors.turquoiseLight,
                  baseColor: AppColors.turquoise,
                  depthColor: AppColors.turquoiseDark,
                  height: 58,
                  fontSize: 19,
                  expand: true,
                  onPressed: onWardrobe,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: CartoonButton(
                  label: AppStrings.shop,
                  icon: Icons.storefront_rounded,
                  topColor: AppColors.saffronLight,
                  baseColor: AppColors.saffron,
                  depthColor: AppColors.saffronDark,
                  textColor: AppColors.warmInk,
                  height: 58,
                  fontSize: 19,
                  expand: true,
                  onPressed: onShop,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          CartoonButton(
            label: AppStrings.settings,
            icon: Icons.settings_rounded,
            topColor: const Color(0xFFB389D4),
            baseColor: AppColors.berry,
            depthColor: AppColors.berryDark,
            height: 54,
            fontSize: 18,
            expand: true,
            onPressed: onSettings,
          ),
        ],
      ),
    );
  }
}
