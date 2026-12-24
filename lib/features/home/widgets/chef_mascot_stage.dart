import 'package:material_ui/material_ui.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Interactive animated mascot stage featuring our custom 2D cartoon Kurdish chef.
/// Gently breathes while idle and gives a cheerful bounce + greeting on tap!
class ChefMascotStage extends StatefulWidget {
  const ChefMascotStage({
    super.key,
    required this.animate,
    required this.maxHeight,
    required this.onTapChef,
  });

  final bool animate;
  final double maxHeight;
  final VoidCallback onTapChef;

  @override
  State<ChefMascotStage> createState() => _ChefMascotStageState();
}

class _ChefMascotStageState extends State<ChefMascotStage>
    with TickerProviderStateMixin {
  late final AnimationController _idleController;
  late final AnimationController _hopController;
  int _greetingIndex = 0;

  static const List<String> _greetings = [
    AppStrings.greetingBadge,
    'Ready to cook tasty Dolma?',
    'Let’s pour warm Kurdish çay!',
    'Tap Play to visit our kitchen!',
  ];

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _hopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    if (widget.animate) {
      _idleController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant ChefMascotStage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_idleController.isAnimating) {
      _idleController.repeat(reverse: true);
    } else if (!widget.animate && _idleController.isAnimating) {
      _idleController.stop();
      _idleController.value = 0;
    }
  }

  @override
  void dispose() {
    _idleController.dispose();
    _hopController.dispose();
    super.dispose();
  }

  void _handleTap() {
    widget.onTapChef();
    setState(() {
      _greetingIndex = (_greetingIndex + 1) % _greetings.length;
    });
    _hopController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Speech bubble pill
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, anim) =>
              ScaleTransition(scale: anim, child: child),
          child: Container(
            key: ValueKey(_greetingIndex),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.cream.withValues(alpha: 0.96),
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
            child: Text(
              _greetings[_greetingIndex],
              textAlign: TextAlign.center,
              style: AppTextStyles.label(fontSize: 14),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Mascot with grounded warm shadow
        GestureDetector(
          onTap: _handleTap,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  width: widget.maxHeight * 0.42,
                  height: 22,
                  margin: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    color: AppColors.warmInk.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                AnimatedBuilder(
                  animation: Listenable.merge([_idleController, _hopController]),
                  builder: (context, child) {
                    final idleBob = widget.animate
                        ? Curves.easeInOut.transform(_idleController.value)
                        : 0.0;
                    final hop = Curves.easeOut.transform(
                      _hopController.value <= 0.5
                          ? _hopController.value * 2
                          : (1 - _hopController.value) * 2,
                    );
                    final scaleY = 1.0 + (idleBob * 0.025) + (hop * 0.06);
                    final scaleX = 1.0 - (idleBob * 0.015) - (hop * 0.03);
                    final dy = -hop * 22.0;

                    return Transform.translate(
                      offset: Offset(0, dy),
                      child: Transform(
                        alignment: Alignment.bottomCenter,
                        transform: Matrix4.diagonal3Values(scaleX, scaleY, 1.0),
                        child: child,
                      ),
                    );
                  },
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: widget.maxHeight),
                    child: Image.asset(
                      AppAssets.chefMascot,
                      fit: BoxFit.contain,
                      semanticLabel: 'Friendly Kurdish Child Chef Mascot',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
