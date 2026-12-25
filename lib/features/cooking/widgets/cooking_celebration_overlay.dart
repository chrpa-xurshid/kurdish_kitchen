import 'package:material_ui/material_ui.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/cooking_recipe.dart';
import '../../../shared/widgets/cartoon_button.dart';
import '../../../shared/widgets/cartoon_card.dart';
import '../../../shared/widgets/cooking_art_painter.dart';
import '../../../shared/widgets/kurdish_pattern_painter.dart';

/// Joyful reward celebration card displayed after completing a Kurdish dish.
class CookingCelebrationCard extends StatelessWidget {
  const CookingCelebrationCard({
    super.key,
    required this.recipe,
    required this.coinsEarned,
    required this.starsEarned,
    required this.onCookAgain,
    required this.onDone,
  });

  final CookingRecipe recipe;
  final int coinsEarned;
  final int starsEarned;
  final VoidCallback onCookAgain;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: CartoonCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Trio of sparkling golden reward stars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: CustomPaint(painter: CartoonStarPainter()),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: CustomPaint(painter: CartoonStarPainter()),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: CustomPaint(painter: CartoonStarPainter()),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Bêjî! Delicious!',
                style: AppTextStyles.heading(
                  fontSize: 28,
                  color: AppColors.oliveDark,
                ),
              ),
              Text(
                '${recipe.name} (${recipe.kurdishName}) is ready!',
                textAlign: TextAlign.center,
                style: AppTextStyles.label(
                  fontSize: 15.5,
                  color: AppColors.turquoiseDark,
                ),
              ),
              const SizedBox(height: 14),
              if (recipe.completedImageAsset != null)
                SizedBox(
                  height: 145,
                  child: Image.asset(
                    recipe.completedImageAsset!,
                    fit: BoxFit.contain,
                  ),
                )
              else
                const KebabPlatterArt(size: 165),
              const SizedBox(height: 14),
              // Reward pills
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 8,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.saffronLight,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.warmInk, width: 2.3),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(AppAssets.iconCoin, width: 24, height: 24),
                        const SizedBox(width: 8),
                        Text(
                          '+$coinsEarned Coins',
                          style: AppTextStyles.hudNumber(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  if (starsEarned > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.turquoiseLight,
                        borderRadius: BorderRadius.circular(22),
                        border:
                            Border.all(color: AppColors.warmInk, width: 2.3),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 22,
                            height: 22,
                            child: CustomPaint(painter: CartoonStarPainter()),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '+$starsEarned Bonus Star!',
                            style: AppTextStyles.hudNumber(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              CartoonButton(
                label: 'Cook Again',
                icon: Icons.replay_rounded,
                topColor: AppColors.saffronLight,
                baseColor: AppColors.saffron,
                depthColor: AppColors.saffronDark,
                textColor: AppColors.warmInk,
                height: 50,
                fontSize: 17,
                expand: true,
                onPressed: onCookAgain,
              ),
              const SizedBox(height: 10),
              CartoonButton(
                label: 'Back to Kitchen',
                icon: Icons.check_rounded,
                topColor: AppColors.oliveLight,
                baseColor: AppColors.olive,
                depthColor: AppColors.oliveDark,
                height: 50,
                fontSize: 17,
                expand: true,
                onPressed: onDone,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
