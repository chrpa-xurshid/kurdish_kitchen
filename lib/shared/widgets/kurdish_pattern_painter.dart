import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

/// Paints a crisp 2D cartoon Kurdish-inspired 8-pointed golden sun star emblem.
class KurdishSunPainter extends CustomPainter {
  const KurdishSunPainter({this.fillColor = AppColors.saffron});

  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outer = size.shortestSide * 0.48;
    final inner = size.shortestSide * 0.24;
    const points = 12;

    final path = Path();
    for (int i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outer : inner;
      final angle = -math.pi / 2 + (i * math.pi / points);
      final pt = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();

    final fillPaint = Paint()
      ..shader = RadialGradient(
        colors: [AppColors.saffronLight, fillColor, AppColors.saffronDark],
        center: const Alignment(-0.2, -0.3),
      ).createShader(Rect.fromCircle(center: center, radius: outer));

    final strokePaint = Paint()
      ..color = AppColors.warmInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.shortestSide * 0.06
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);

    // Inner glossy circle
    canvas.drawCircle(
      center,
      inner * 0.72,
      Paint()..color = AppColors.saffronLight,
    );
    canvas.drawCircle(
      center,
      inner * 0.72,
      Paint()
        ..color = AppColors.warmInk.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.shortestSide * 0.03,
    );
  }

  @override
  bool shouldRepaint(covariant KurdishSunPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor;
}

/// Paints a charming glossy 5-point cartoon reward star icon.
class CartoonStarPainter extends CustomPainter {
  const CartoonStarPainter({
    this.fillColor = AppColors.saffron,
    this.outlineColor = AppColors.warmInk,
  });

  final Color fillColor;
  final Color outlineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outer = size.shortestSide * 0.45;
    final inner = size.shortestSide * 0.22;
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(center.dx + math.cos(a) * r, center.dy + math.sin(a) * r);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();

    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          colors: [AppColors.saffronLight, fillColor, AppColors.saffronDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromCircle(center: center, radius: outer)),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = outlineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.8, size.shortestSide * 0.085)
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CartoonStarPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor;
}

/// Decorative woven kilim diamond ribbon divider.
class KilimDivider extends StatelessWidget {
  const KilimDivider({super.key, this.height = 12});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _KilimRibbonPainter()),
    );
  }
}

class _KilimRibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      AppColors.turquoise,
      AppColors.pomegranate,
      AppColors.saffron,
      AppColors.olive,
    ];
    final step = size.height * 1.4;
    final count = (size.width / step).ceil();

    for (int i = 0; i < count; i++) {
      final cx = i * step + step / 2;
      final cy = size.height / 2;
      final halfW = step * 0.36;
      final halfH = size.height * 0.42;

      final diamond = Path()
        ..moveTo(cx, cy - halfH)
        ..lineTo(cx + halfW, cy)
        ..lineTo(cx, cy + halfH)
        ..lineTo(cx - halfW, cy)
        ..close();

      canvas.drawPath(diamond, Paint()..color = colors[i % colors.length]);
      canvas.drawCircle(
        Offset(cx, cy),
        halfH * 0.28,
        Paint()..color = AppColors.cream,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
