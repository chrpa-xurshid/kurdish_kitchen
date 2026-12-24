import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'cartoon_button.dart';

/// Shared illustrated backdrop scaffold used across secondary screens
/// to maintain cohesive visual identity from the Home Screen onward.
class CartoonScaffold extends StatelessWidget {
  const CartoonScaffold({
    super.key,
    required this.title,
    required this.backgroundAsset,
    required this.body,
    required this.onBack,
    this.trailing,
  });

  final String title;
  final String backgroundAsset;
  final Widget body;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            backgroundAsset,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          // Warm sunlit parchment scrim keeps text crystal-clear
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.warmInk.withValues(alpha: 0.35),
                  AppColors.cream.withValues(alpha: 0.55),
                  AppColors.parchment.withValues(alpha: 0.72),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  child: Row(
                    children: [
                      CartoonIconButton(
                        icon: Icons.arrow_back_rounded,
                        tooltip: 'Back',
                        backgroundColor: AppColors.cream,
                        onPressed: onBack,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cream.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.warmInk,
                              width: 2.6,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.warmInk.withValues(alpha: 0.3),
                                offset: const Offset(0, 3),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.heading(fontSize: 22),
                          ),
                        ),
                      ),
                      if (trailing != null) ...[
                        const SizedBox(width: 12),
                        trailing!,
                      ],
                    ],
                  ),
                ),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
