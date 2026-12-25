import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/cooking_recipe.dart';

/// Visual 1 → 2 → 3 → 4 step tracker guiding children smoothly through each Kurdish recipe.
class StepProgressBar extends StatelessWidget {
  const StepProgressBar({
    super.key,
    required this.steps,
    required this.currentIndex,
  });

  final List<CookingStepSpec> steps;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 8,
      children: [
        for (int i = 0; i < steps.length; i++)
          _StepChip(
            number: i + 1,
            title: steps[i].title,
            done: i < currentIndex,
            active: i == currentIndex,
          ),
      ],
    );
  }
}

class _StepChip extends StatelessWidget {
  const _StepChip({
    required this.number,
    required this.title,
    required this.done,
    required this.active,
  });

  final int number;
  final String title;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final bg = done
        ? AppColors.turquoise
        : active
            ? AppColors.saffronLight
            : AppColors.cream.withValues(alpha: 0.85);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active ? AppColors.oliveDark : AppColors.warmInk,
          width: active ? 2.8 : 2.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done
                  ? AppColors.white
                  : active
                      ? AppColors.olive
                      : AppColors.sand,
            ),
            child: done
                ? const Icon(
                    Icons.check_rounded,
                    size: 14,
                    color: AppColors.turquoiseDark,
                  )
                : Text(
                    '$number',
                    style: AppTextStyles.label(
                      fontSize: 12,
                      color: active ? AppColors.white : AppColors.warmInk,
                    ),
                  ),
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: AppTextStyles.label(
              fontSize: 12.5,
              color: done ? AppColors.white : AppColors.warmInk,
            ),
          ),
        ],
      ),
    );
  }
}
