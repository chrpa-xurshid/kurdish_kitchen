import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'kurdish_pattern_painter.dart';

/// Polished 2D cartoon game title plaque with crisp layered outline,
/// Kurdish sun emblem, and gentle floating animation.
class AnimatedGameLogo extends StatefulWidget {
  const AnimatedGameLogo({
    super.key,
    required this.animate,
    this.compact = false,
  });

  final bool animate;
  final bool compact;

  @override
  State<AnimatedGameLogo> createState() => _AnimatedGameLogoState();
}

class _AnimatedGameLogoState extends State<AnimatedGameLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedGameLogo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleSize = widget.compact ? 38.0 : 54.0;
    final subSize = widget.compact ? 14.0 : 16.0;
    final sunSize = widget.compact ? 42.0 : 54.0;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final floatY = widget.animate
            ? Curves.easeInOut.transform(_controller.value) * -6.0
            : 0.0;
        return Transform.translate(offset: Offset(0, floatY), child: child);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Crown Kurdish Sun Emblem
          SizedBox(
            width: sunSize,
            height: sunSize,
            child: const CustomPaint(painter: KurdishSunPainter()),
          ),
          Transform.translate(
            offset: const Offset(0, -10),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: widget.compact ? 22 : 30,
                vertical: widget.compact ? 12 : 14,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.pomegranateLight, AppColors.pomegranate],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.warmInk, width: 3.5),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.pomegranateDark,
                    offset: Offset(0, 6),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x663D261C),
                    offset: Offset(0, 10),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: AppColors.cardShadow,
                    offset: Offset(0, 16),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OutlinedTitleText(
                    text: AppStrings.appTitle,
                    fontSize: titleSize,
                  ),
                  const SizedBox(height: 2),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.warmInk, width: 2),
                    ),
                    child: Text(
                      AppStrings.appSubtitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label(
                        fontSize: subSize,
                        color: AppColors.warmInk,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutlinedTitleText extends StatelessWidget {
  const _OutlinedTitleText({required this.text, required this.fontSize});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.displayTitle(fontSize: fontSize).copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 7
              ..strokeJoin = StrokeJoin.round
              ..color = AppColors.warmInk,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.displayTitle(
            fontSize: fontSize,
            color: AppColors.saffronLight,
          ),
        ),
      ],
    );
  }
}
