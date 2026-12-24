import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

/// Subtle sunlit floating sparkles that add cozy storybook life to the home screen.
/// Automatically pauses when the player enables Gentle Motion in Settings.
class FloatingParticles extends StatefulWidget {
  const FloatingParticles({
    super.key,
    required this.enabled,
    this.count = 14,
  });

  final bool enabled;
  final int count;

  @override
  State<FloatingParticles> createState() => _FloatingParticlesState();
}

class _FloatingParticlesState extends State<FloatingParticles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ParticleSeed> _seeds;

  @override
  void initState() {
    super.initState();
    final rng = math.Random(42);
    _seeds = List.generate(
      widget.count,
      (_) => _ParticleSeed(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: 3 + rng.nextDouble() * 5,
        speed: 0.4 + rng.nextDouble() * 0.8,
        phase: rng.nextDouble() * math.pi * 2,
      ),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
    if (widget.enabled) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FloatingParticles oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.enabled && _controller.isAnimating) {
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
    if (!widget.enabled) return const SizedBox.shrink();
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ParticlesPainter(
              progress: _controller.value,
              seeds: _seeds,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _ParticleSeed {
  const _ParticleSeed({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.phase,
  });

  final double x;
  final double y;
  final double size;
  final double speed;
  final double phase;
}

class _ParticlesPainter extends CustomPainter {
  const _ParticlesPainter({required this.progress, required this.seeds});

  final double progress;
  final List<_ParticleSeed> seeds;

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in seeds) {
      final t = (progress * s.speed + s.phase / (math.pi * 2)) % 1.0;
      final px = s.x * size.width + math.sin(t * math.pi * 2 + s.phase) * 18;
      final py = ((s.y - t) % 1.0) * size.height;
      final twinkle = 0.35 + 0.55 * (0.5 + 0.5 * math.sin(t * math.pi * 4));

      canvas.drawCircle(
        Offset(px, py),
        s.size,
        Paint()..color = AppColors.saffronLight.withValues(alpha: twinkle * 0.55),
      );
      canvas.drawCircle(
        Offset(px, py),
        s.size * 0.45,
        Paint()..color = AppColors.white.withValues(alpha: twinkle * 0.8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
