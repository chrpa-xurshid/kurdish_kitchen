import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Tactile 2D cartoon beveled button with press-down squash animation,
/// crisp warm-brown outline, top glossy highlight, and optional icon.
class CartoonButton extends StatefulWidget {
  const CartoonButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.topColor = AppColors.oliveLight,
    this.baseColor = AppColors.olive,
    this.depthColor = AppColors.oliveDark,
    this.textColor = AppColors.white,
    this.height = 60,
    this.fontSize = 22,
    this.borderRadius = 22,
    this.expand = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color topColor;
  final Color baseColor;
  final Color depthColor;
  final Color textColor;
  final double height;
  final double fontSize;
  final double borderRadius;
  final bool expand;

  @override
  State<CartoonButton> createState() => _CartoonButtonState();
}

class _CartoonButtonState extends State<CartoonButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double depth = _pressed ? 2 : 6;
    final double translateY = _pressed ? 4 : 0;

    return Semantics(
      button: true,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(true),
        onTapCancel: () => _setPressed(false),
        onTapUp: (_) {
          _setPressed(false);
          widget.onPressed();
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: SizedBox(
            width: widget.expand ? double.infinity : null,
            height: widget.height + 6,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              curve: Curves.easeOut,
              transform: Matrix4.translationValues(0, translateY, 0),
              margin: EdgeInsets.only(bottom: depth),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(color: AppColors.warmInk, width: 3),
                gradient: LinearGradient(
                  colors: [widget.topColor, widget.baseColor],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.depthColor,
                    offset: Offset(0, depth),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: AppColors.warmInk.withValues(alpha: 0.45),
                    offset: Offset(0, depth + 3),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: AppColors.cardShadow,
                    offset: Offset(0, depth + 6),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius - 3),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Soft top glossy rim highlight
                    Positioned(
                      top: 3,
                      left: 10,
                      right: 10,
                      height: widget.height * 0.32,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(widget.borderRadius),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.white.withValues(alpha: 0.42),
                              AppColors.white.withValues(alpha: 0.0),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Row(
                        mainAxisSize: widget.expand
                            ? MainAxisSize.max
                            : MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              color: widget.textColor,
                              size: widget.fontSize + 5,
                              shadows: const [
                                Shadow(
                                  color: Color(0x553D261C),
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                          ],
                          Flexible(
                            child: Text(
                              widget.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.button(
                                fontSize: widget.fontSize,
                                color: widget.textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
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

/// Compact circular cartoon icon button used in top HUD bars.
class CartoonIconButton extends StatefulWidget {
  const CartoonIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.backgroundColor = AppColors.cream,
    this.iconColor = AppColors.warmInk,
    this.size = 48,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final double size;

  @override
  State<CartoonIconButton> createState() => _CartoonIconButtonState();
}

class _CartoonIconButtonState extends State<CartoonIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final double depth = _pressed ? 1 : 4;
    return Tooltip(
      message: widget.tooltip,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onPressed();
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            width: widget.size,
            height: widget.size,
            transform: Matrix4.translationValues(0, _pressed ? 3 : 0, 0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.backgroundColor,
              border: Border.all(color: AppColors.warmInk, width: 2.6),
              boxShadow: [
                BoxShadow(
                  color: AppColors.warmInk.withValues(alpha: 0.72),
                  offset: Offset(0, depth),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Icon(
              widget.icon,
              color: widget.iconColor,
              size: widget.size * 0.52,
            ),
          ),
        ),
      ),
    );
  }
}
