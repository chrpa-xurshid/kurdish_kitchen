import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

/// Signature cream/parchment card with crisp warm-brown cartoon outline and lip shadow.
class CartoonCard extends StatelessWidget {
  const CartoonCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = 24,
    this.backgroundColor,
    this.borderColor = AppColors.warmInk,
    this.borderWidth = 2.8,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color? backgroundColor;
  final Color borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.cream.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: AppColors.warmInk.withValues(alpha: 0.28),
            offset: const Offset(0, 5),
            blurRadius: 0,
          ),
          const BoxShadow(
            color: AppColors.cardShadow,
            offset: Offset(0, 10),
            blurRadius: 18,
          ),
        ],
      ),
      child: child,
    );
  }
}
