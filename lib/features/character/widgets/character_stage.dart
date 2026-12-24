import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/chef_character_config.dart';
import '../../../shared/widgets/cartoon_button.dart';
import '../../../shared/widgets/cartoon_card.dart';
import '../../../shared/widgets/kurdish_chef_avatar.dart';

/// Interactive dressing-room pedestal displaying the live animated Kurdish chef,
/// chef name badge, Surprise Me randomizer, and Save & Wear confirmation button.
class CharacterStage extends StatelessWidget {
  const CharacterStage({
    super.key,
    required this.config,
    required this.animate,
    required this.celebrateTrigger,
    required this.hasUnsavedChanges,
    required this.useCustomOnHome,
    required this.onRandomize,
    required this.onSave,
    required this.onToggleHomeAvatar,
    required this.onTapAvatar,
  });

  final ChefCharacterConfig config;
  final bool animate;
  final int celebrateTrigger;
  final bool hasUnsavedChanges;
  final bool useCustomOnHome;
  final VoidCallback onRandomize;
  final VoidCallback onSave;
  final ValueChanged<bool> onToggleHomeAvatar;
  final VoidCallback onTapAvatar;

  @override
  Widget build(BuildContext context) {
    return CartoonCard(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Name badge plaque
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(22),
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
                const Icon(
                  Icons.restaurant_menu_rounded,
                  size: 18,
                  color: AppColors.warmInk,
                ),
                const SizedBox(width: 7),
                Text(
                  config.chefName,
                  style: AppTextStyles.heading(
                    fontSize: 19,
                    color: AppColors.warmInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Live animated chef stage with cozy Kurdish woven rug pedestal
          GestureDetector(
            onTap: onTapAvatar,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Container(
                height: 270,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      AppColors.cream,
                      config.outfitColor.withValues(alpha: 0.18),
                    ],
                    radius: 0.9,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.warmInk.withValues(alpha: 0.22),
                    width: 2.2,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    // Circular woven rug pedestal
                    Positioned(
                      bottom: 12,
                      child: Container(
                        width: 174,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.pomegranate.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: AppColors.warmInk,
                            width: 2.4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.saffron.withValues(alpha: 0.5),
                              spreadRadius: -5,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 140,
                            height: 22,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: AppColors.saffronLight,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Subtle outfit Kurdish label chip
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cream.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.warmInk,
                            width: 1.8,
                          ),
                        ),
                        child: Text(
                          config.outfitStyle.label,
                          style: AppTextStyles.label(fontSize: 12),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.turquoise.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.warmInk,
                            width: 1.8,
                          ),
                        ),
                        child: Text(
                          config.headwearStyle.label,
                          style: AppTextStyles.label(
                            fontSize: 12,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                    // Live Animated Avatar
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: KurdishChefAvatar(
                        config: config,
                        animate: animate,
                        size: 225,
                        celebrateTrigger: celebrateTrigger,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Action buttons: Surprise Me + Save & Wear
          Row(
            children: [
              Expanded(
                child: CartoonButton(
                  label: 'Surprise!',
                  icon: Icons.casino_rounded,
                  topColor: AppColors.saffronLight,
                  baseColor: AppColors.saffron,
                  depthColor: AppColors.saffronDark,
                  textColor: AppColors.warmInk,
                  height: 48,
                  fontSize: 17,
                  expand: true,
                  onPressed: onRandomize,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CartoonButton(
                  label: hasUnsavedChanges ? 'Save Look' : 'Saved!',
                  icon: hasUnsavedChanges
                      ? Icons.check_circle_rounded
                      : Icons.verified_rounded,
                  topColor: hasUnsavedChanges
                      ? AppColors.oliveLight
                      : AppColors.turquoiseLight,
                  baseColor: hasUnsavedChanges
                      ? AppColors.olive
                      : AppColors.turquoise,
                  depthColor: hasUnsavedChanges
                      ? AppColors.oliveDark
                      : AppColors.turquoiseDark,
                  height: 48,
                  fontSize: 17,
                  expand: true,
                  onPressed: onSave,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Toggle to display custom chef live on Home Screen
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.parchment,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.warmInk.withValues(alpha: 0.2),
                width: 1.8,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.home_rounded,
                  color: AppColors.turquoiseDark,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Show on Home Screen',
                    style: AppTextStyles.label(fontSize: 13.5),
                  ),
                ),
                Switch(
                  value: useCustomOnHome,
                  onChanged: onToggleHomeAvatar,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
