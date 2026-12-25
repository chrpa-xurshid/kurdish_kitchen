import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../game/restaurant_layout.dart';
import '../../../models/restaurant_station.dart';

/// Soft animated steam puffs above hot kitchen stations plus warm golden
/// halos around hanging brass lanterns in Sunset and Lantern Night modes.
/// Automatically freezes gracefully when Gentle Motion is enabled.
class AmbientSteamLayer extends StatefulWidget {
  const AmbientSteamLayer({
    super.key,
    required this.animate,
    required this.lighting,
    required this.stations,
  });

  final bool animate;
  final RestaurantLighting lighting;
  final List<RestaurantStation> stations;

  @override
  State<AmbientSteamLayer> createState() => _AmbientSteamLayerState();
}

class _AmbientSteamLayerState extends State<AmbientSteamLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AmbientSteamLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _AmbientPainter(
              progress: widget.animate ? _controller.value : 0.25,
              lighting: widget.lighting,
              stations: widget.stations,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _AmbientPainter extends CustomPainter {
  const _AmbientPainter({
    required this.progress,
    required this.lighting,
    required this.stations,
  });

  final double progress;
  final RestaurantLighting lighting;
  final List<RestaurantStation> stations;

  @override
  void paint(Canvas canvas, Size size) {
    final glowBoost = switch (lighting) {
      RestaurantLighting.morning => 0.14,
      RestaurantLighting.sunset => 0.34,
      RestaurantLighting.evening => 0.56,
    };

    // Overhead brass lantern pulsing halos
    final pulse = 0.90 + 0.10 * math.sin(progress * math.pi * 2);
    for (final (lx, ly, r) in RestaurantLayout.lanternGlows) {
      final center = Offset(lx * size.width, ly * size.height);
      final radius = r * (size.width / 1000).clamp(0.65, 1.35) * pulse;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.saffronLight.withValues(alpha: glowBoost),
            AppColors.saffron.withValues(alpha: glowBoost * 0.45),
            AppColors.saffron.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }

    // Warm station glows & gentle rising steam wisps
    for (int idx = 0; idx < stations.length; idx++) {
      final st = stations[idx];
      final anchor = Offset(st.normX * size.width, st.normY * size.height);

      if (st.hasWarmGlow) {
        final r = 46.0 * (size.width / 1000).clamp(0.7, 1.25) * pulse;
        canvas.drawCircle(
          anchor,
          r,
          Paint()
            ..shader = RadialGradient(
              colors: [
                AppColors.saffronLight.withValues(alpha: glowBoost * 0.72),
                AppColors.saffron.withValues(alpha: 0.0),
              ],
            ).createShader(Rect.fromCircle(center: anchor, radius: r)),
        );
      }

      if (st.hasSteam) {
        for (int p = 0; p < 3; p++) {
          final phase = (progress + idx * 0.19 + p * 0.33) % 1.0;
          final dy = -18.0 - phase * 44.0;
          final dx = math.sin(phase * math.pi * 2 + idx) * 8.0;
          final alpha = (1.0 - phase) * 0.55;
          final radius = 5.0 + phase * 8.0;

          canvas.drawCircle(
            anchor + Offset(dx, dy),
            radius,
            Paint()..color = AppColors.cream.withValues(alpha: alpha),
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AmbientPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.lighting != lighting;
}
