import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../models/cooking_recipe.dart';

/// Interactive cel-shaded 2D cartoon cooking canvas that visibly reacts to
/// every player tap/stir/pour/grill action (`stepProgress` from 0.0 to 1.0).
class CookingStageArt extends StatelessWidget {
  const CookingStageArt({
    super.key,
    required this.dishId,
    required this.kind,
    required this.stepProgress,
    required this.tapsDone,
    required this.totalTaps,
    required this.bounceValue,
  });

  final String dishId;
  final CookingStepKind kind;
  final double stepProgress;
  final int tapsDone;
  final int totalTaps;
  final double bounceValue;

  @override
  Widget build(BuildContext context) {
    final scale = 1.0 + math.sin(bounceValue * math.pi) * 0.08;
    return Transform.scale(
      scale: scale,
      child: CustomPaint(
        painter: _CookingStagePainter(
          dishId: dishId,
          kind: kind,
          progress: stepProgress,
          tapsDone: tapsDone,
          totalTaps: totalTaps,
          pulse: bounceValue,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

/// Crisp original 2D cartoon Kurdish Kebab platter for completed Kebab dish & menu card.
class KebabPlatterArt extends StatelessWidget {
  const KebabPlatterArt({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.85,
      child: CustomPaint(painter: _KebabPlatterPainter()),
    );
  }
}

class _CookingStagePainter extends CustomPainter {
  const _CookingStagePainter({
    required this.dishId,
    required this.kind,
    required this.progress,
    required this.tapsDone,
    required this.totalTaps,
    required this.pulse,
  });

  final String dishId;
  final CookingStepKind kind;
  final double progress;
  final int tapsDone;
  final int totalTaps;
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 320, size.height / 240);
    final dx = (size.width - 320 * scale) / 2;
    final dy = (size.height - 240 * scale) / 2;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale, scale);

    final ink = Paint()
      ..color = AppColors.warmInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Warm tabletop shadow circle
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(160, 198), width: 220, height: 34),
      Paint()..color = AppColors.warmInk.withValues(alpha: 0.14),
    );

    switch (kind) {
      case CookingStepKind.wash:
        _drawWashBasin(canvas, ink);
        break;
      case CookingStepKind.mix:
      case CookingStepKind.season:
        _drawMixingBowl(canvas, ink);
        break;
      case CookingStepKind.fillPot:
        _drawFillPot(canvas, ink);
        break;
      case CookingStepKind.simmer:
        _drawSimmerPot(canvas, ink);
        break;
      case CookingStepKind.pour:
        _drawPourTea(canvas, ink);
        break;
      case CookingStepKind.skewer:
        _drawSkewerBoard(canvas, ink);
        break;
      case CookingStepKind.grill:
        _drawGrill(canvas, ink);
        break;
      case CookingStepKind.plate:
        if (dishId == 'kurdish_tea') {
          _drawTeaPlating(canvas, ink);
        } else {
          _drawKebabPlating(canvas, ink);
        }
        break;
    }

    canvas.restore();
  }

  void _drawWashBasin(Canvas canvas, Paint ink) {
    final waterTint = dishId == 'kurdish_tea'
        ? const Color(0xFF7FD5EB)
        : const Color(0xFF8BE2DC);

    // Basin body
    final basin = Path()
      ..moveTo(56, 118)
      ..quadraticBezierTo(62, 198, 160, 198)
      ..quadraticBezierTo(258, 198, 264, 118)
      ..close();
    canvas.drawPath(basin, Paint()..color = AppColors.turquoise);
    canvas.drawPath(basin, ink);

    // Rim & water
    final waterRect = Rect.fromCenter(
      center: const Offset(160, 118),
      width: 210,
      height: 56,
    );
    canvas.drawOval(waterRect, Paint()..color = AppColors.cream);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(160, 120), width: 194, height: 44),
      Paint()..color = waterTint,
    );
    canvas.drawOval(waterRect, ink);

    // Fresh items washed so far
    if (dishId == 'kurdish_tea') {
      final level = (progress * 40).clamp(6.0, 40.0);
      canvas.drawCircle(
        const Offset(160, 108),
        12 + level * 0.25,
        Paint()..color = AppColors.white.withValues(alpha: 0.72),
      );
    } else {
      final colors = [
        AppColors.olive,
        AppColors.pomegranate,
        const Color(0xFF69A854),
        const Color(0xFFF3C88B),
      ];
      for (int i = 0; i < math.min(tapsDone, 4); i++) {
        final cx = 104.0 + i * 38.0;
        canvas.drawCircle(Offset(cx, 116), 17, Paint()..color = colors[i]);
        canvas.drawCircle(Offset(cx, 116), 17, ink);
      }
    }

    // Sparkling water bubbles
    for (int i = 0; i < tapsDone + 2; i++) {
      final bx = 92.0 + (i * 31.0) % 140;
      final by = 84.0 - (i % 3) * 14.0 - pulse * 10;
      final r = 5.0 + (i % 3) * 3.0;
      canvas.drawCircle(
        Offset(bx, by),
        r,
        Paint()..color = AppColors.white.withValues(alpha: 0.78),
      );
      canvas.drawCircle(
        Offset(bx, by),
        r,
        Paint()
          ..color = AppColors.turquoiseDark.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
    }
  }

  void _drawMixingBowl(Canvas canvas, Paint ink) {
    final bowl = Path()
      ..moveTo(64, 110)
      ..quadraticBezierTo(68, 198, 160, 198)
      ..quadraticBezierTo(252, 198, 256, 110)
      ..close();
    canvas.drawPath(bowl, Paint()..color = AppColors.terracotta);
    canvas.drawPath(bowl, ink);

    // Kilim band accent on bowl
    canvas.drawLine(
      const Offset(80, 152),
      const Offset(240, 152),
      Paint()
        ..color = AppColors.saffron
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );

    final rim = Rect.fromCenter(
      center: const Offset(160, 110),
      width: 196,
      height: 50,
    );
    final fillColor = dishId == 'dolma'
        ? const Color(0xFFF6E3BD)
        : dishId == 'kurdish_tea'
            ? const Color(0xFF5D3A24)
            : const Color(0xFFD58362);
    canvas.drawOval(rim, Paint()..color = fillColor);
    canvas.drawOval(rim, ink);

    // Stirred herbs & spices inside
    final angle = progress * math.pi * 4;
    final herbColors = [
      AppColors.olive,
      AppColors.pomegranate,
      AppColors.saffron,
    ];
    for (int i = 0; i < 6; i++) {
      final a = angle + i * (math.pi * 2 / 6);
      final rx = math.cos(a) * (24 + (i % 2) * 26);
      final ry = math.sin(a) * 10;
      canvas.drawCircle(
        Offset(160 + rx, 110 + ry),
        6.5,
        Paint()..color = herbColors[i % herbColors.length],
      );
    }

    // Wooden stirring spoon dipping into bowl
    canvas.save();
    canvas.translate(160 + math.cos(angle) * 28, 102);
    canvas.rotate(-0.35 + math.sin(angle) * 0.25);
    final handle = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-7, -76, 14, 78),
      const Radius.circular(7),
    );
    canvas.drawRRect(handle, Paint()..color = const Color(0xFFC98A54));
    canvas.drawRRect(handle, ink);
    canvas.restore();
  }

  void _drawFillPot(Canvas canvas, Paint ink) {
    // Copper pot body
    final pot = RRect.fromRectAndCorners(
      const Rect.fromLTWH(68, 96, 184, 100),
      bottomLeft: const Radius.circular(42),
      bottomRight: const Radius.circular(42),
      topLeft: const Radius.circular(10),
      topRight: const Radius.circular(10),
    );
    canvas.drawRRect(pot, Paint()..color = const Color(0xFFDF8B49));
    canvas.drawRRect(pot, ink);

    // Handles
    for (final x in [50.0, 250.0]) {
      final h = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, 118, 22, 18),
        const Radius.circular(8),
      );
      canvas.drawRRect(h, Paint()..color = AppColors.saffronDark);
      canvas.drawRRect(h, ink);
    }

    // Inner opening
    final opening = Rect.fromCenter(
      center: const Offset(160, 102),
      width: 176,
      height: 52,
    );
    canvas.drawOval(opening, Paint()..color = const Color(0xFF5A3724));
    canvas.drawOval(opening, ink);

    // Neatly tucked dolma pieces appearing per tap
    final slots = [
      (const Offset(116, 102), AppColors.olive),
      (const Offset(160, 96), AppColors.pomegranate),
      (const Offset(204, 102), const Color(0xFF63AD58)),
      (const Offset(160, 114), const Color(0xFFF3C88B)),
    ];
    for (int i = 0; i < slots.length; i++) {
      final (pt, color) = slots[i];
      if (i < tapsDone) {
        canvas.drawOval(
          Rect.fromCenter(center: pt, width: 42, height: 24),
          Paint()..color = color,
        );
        canvas.drawOval(
          Rect.fromCenter(center: pt, width: 42, height: 24),
          ink,
        );
      } else {
        canvas.drawOval(
          Rect.fromCenter(center: pt, width: 38, height: 20),
          Paint()
            ..color = AppColors.cream.withValues(alpha: 0.35)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0,
        );
      }
    }
  }

  void _drawSimmerPot(Canvas canvas, Paint ink) {
    // Cozy warm flame under pot
    for (int i = 0; i < 3; i++) {
      final fx = 122.0 + i * 38.0;
      final h = 22.0 + progress * 16.0 + (i == 1 ? 8.0 : 0);
      final flame = Path()
        ..moveTo(fx - 14, 206)
        ..quadraticBezierTo(fx, 206 - h, fx + 14, 206)
        ..close();
      canvas.drawPath(flame, Paint()..color = AppColors.pomegranate);
      canvas.drawPath(
        Path()
          ..moveTo(fx - 7, 206)
          ..quadraticBezierTo(fx, 206 - h * 0.58, fx + 7, 206)
          ..close(),
        Paint()..color = AppColors.saffronLight,
      );
    }

    // Pot body
    final pot = RRect.fromRectAndCorners(
      const Rect.fromLTWH(74, 96, 172, 92),
      bottomLeft: const Radius.circular(38),
      bottomRight: const Radius.circular(38),
      topLeft: const Radius.circular(10),
      topRight: const Radius.circular(10),
    );
    canvas.drawRRect(pot, Paint()..color = const Color(0xFFDF8B49));
    canvas.drawRRect(pot, ink);

    // Lid slightly bobbing from cozy simmer steam
    final lidLift = progress * 6.0 + pulse * 4.0;
    final lid = RRect.fromRectAndRadius(
      Rect.fromLTWH(68, 82 - lidLift, 184, 20),
      const Radius.circular(10),
    );
    canvas.drawRRect(lid, Paint()..color = AppColors.saffron);
    canvas.drawRRect(lid, ink);
    canvas.drawCircle(
      Offset(160, 74 - lidLift),
      9,
      Paint()..color = AppColors.saffronLight,
    );
    canvas.drawCircle(Offset(160, 74 - lidLift), 9, ink);

    // Lemon wedge badge beside pot
    if (tapsDone >= 1) {
      canvas.drawCircle(
        const Offset(256, 168),
        22,
        Paint()..color = AppColors.saffron,
      );
      canvas.drawCircle(
        const Offset(256, 168),
        16,
        Paint()..color = AppColors.saffronLight,
      );
      canvas.drawCircle(const Offset(256, 168), 22, ink);
    }

    // Rising aromatic steam clouds
    for (int i = 0; i < math.max(1, tapsDone + 1); i++) {
      final sx = 114.0 + (i * 28.0) % 100;
      final sy = 56.0 - (i % 3) * 14.0 - pulse * 8;
      canvas.drawCircle(
        Offset(sx, sy),
        11.0 + (i % 2) * 4.0,
        Paint()..color = AppColors.cream.withValues(alpha: 0.78),
      );
    }
  }

  void _drawPourTea(Canvas canvas, Paint ink) {
    // Saucer
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(160, 194), width: 150, height: 28),
      Paint()..color = AppColors.turquoise,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(160, 194), width: 150, height: 28),
      ink,
    );

    // Tulip glass outline
    final glassPath = Path()
      ..moveTo(128, 102)
      ..quadraticBezierTo(138, 146, 126, 178)
      ..quadraticBezierTo(160, 196, 194, 178)
      ..quadraticBezierTo(182, 146, 192, 102)
      ..close();

    // Glowing ruby çay liquid rising inside glass
    canvas.save();
    canvas.clipPath(glassPath);
    final fillHeight = (progress * 82.0).clamp(4.0, 82.0);
    canvas.drawRect(
      Rect.fromLTWH(115, 190 - fillHeight, 90, fillHeight + 10),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFF07B32), Color(0xFFB52F1E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(const Rect.fromLTWH(115, 108, 90, 82)),
    );
    canvas.restore();

    canvas.drawPath(glassPath, ink);

    // Tilted copper teapot pouring stream
    if (progress > 0 && progress < 1.0) {
      canvas.drawLine(
        const Offset(214, 72),
        Offset(162, 190 - fillHeight),
        Paint()
          ..color = const Color(0xFFD64526)
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas.save();
    canvas.translate(238, 60);
    canvas.rotate(-0.42);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 64, height: 48),
      Paint()..color = const Color(0xFFDF8B49),
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 64, height: 48),
      ink,
    );
    canvas.restore();
  }

  void _drawTeaPlating(Canvas canvas, Paint ink) {
    _drawPourTea(canvas, ink);
    // Sugar cubes & golden spoon appearing per tap
    if (tapsDone >= 1) {
      final cube1 = RRect.fromRectAndRadius(
        const Rect.fromLTWH(98, 174, 22, 18),
        const Radius.circular(4),
      );
      canvas.drawRRect(cube1, Paint()..color = AppColors.white);
      canvas.drawRRect(cube1, ink);
    }
    if (tapsDone >= 2) {
      final cube2 = RRect.fromRectAndRadius(
        const Rect.fromLTWH(112, 182, 22, 18),
        const Radius.circular(4),
      );
      canvas.drawRRect(cube2, Paint()..color = AppColors.cream);
      canvas.drawRRect(cube2, ink);
    }
    if (tapsDone >= 3) {
      canvas.drawLine(
        const Offset(194, 186),
        const Offset(234, 172),
        Paint()
          ..color = AppColors.saffron
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(
        const Offset(236, 171),
        7,
        Paint()..color = AppColors.saffronLight,
      );
      canvas.drawCircle(const Offset(236, 171), 7, ink);
    }
  }

  void _drawSkewerBoard(Canvas canvas, Paint ink) {
    final board = RRect.fromRectAndRadius(
      const Rect.fromLTWH(46, 86, 228, 108),
      const Radius.circular(20),
    );
    canvas.drawRRect(board, Paint()..color = const Color(0xFFD5A168));
    canvas.drawRRect(board, ink);

    // Draw two skewers filling up with kebab & veggies
    for (int row = 0; row < 2; row++) {
      final y = 122.0 + row * 40.0;
      canvas.drawLine(Offset(64, y), Offset(256, y), ink);
      for (int i = 0; i < 4; i++) {
        final shown = (row * 2 + (i < 2 ? 1 : 2)) <= tapsDone;
        if (!shown) continue;
        final x = 98.0 + i * 42.0;
        final color = i == 1
            ? AppColors.pomegranate
            : i == 2
                ? AppColors.olive
                : const Color(0xFF9C4E2C);
        final piece = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, y), width: 32, height: 22),
          const Radius.circular(9),
        );
        canvas.drawRRect(piece, Paint()..color = color);
        canvas.drawRRect(piece, ink);
      }
    }
  }

  void _drawGrill(Canvas canvas, Paint ink) {
    // Charcoal grill tray
    final tray = RRect.fromRectAndRadius(
      const Rect.fromLTWH(46, 128, 228, 66),
      const Radius.circular(18),
    );
    canvas.drawRRect(tray, Paint()..color = AppColors.warmInkSoft);
    canvas.drawRRect(tray, ink);

    // Glowing embers
    for (int i = 0; i < 6; i++) {
      final ex = 76.0 + i * 34.0;
      canvas.drawCircle(
        Offset(ex, 168),
        11,
        Paint()..color = AppColors.pomegranate.withValues(alpha: 0.72),
      );
      canvas.drawCircle(
        Offset(ex, 168),
        6,
        Paint()..color = AppColors.saffronLight.withValues(alpha: 0.8),
      );
    }

    // Skewers browning smoothly with progress
    final meatColor = Color.lerp(
      const Color(0xFFC9785C),
      const Color(0xFF7D3C1F),
      progress,
    )!;
    for (int row = 0; row < 2; row++) {
      final y = 104.0 + row * 28.0 - (pulse * 6);
      canvas.drawLine(Offset(58, y), Offset(262, y), ink);
      for (int i = 0; i < 4; i++) {
        final x = 96.0 + i * 44.0;
        final c = i == 2 ? AppColors.pomegranate : meatColor;
        final piece = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, y), width: 34, height: 18),
          const Radius.circular(8),
        );
        canvas.drawRRect(piece, Paint()..color = c);
        canvas.drawRRect(piece, ink);
      }
    }

    // Sizzle puffs
    for (int i = 0; i < 4; i++) {
      canvas.drawCircle(
        Offset(88.0 + i * 48.0, 74 - pulse * 10 - (i % 2) * 8),
        8 + (i % 2) * 3,
        Paint()..color = AppColors.cream.withValues(alpha: 0.75),
      );
    }
  }

  void _drawKebabPlating(Canvas canvas, Paint ink) {
    final platter = Rect.fromCenter(
      center: const Offset(160, 152),
      width: 244,
      height: 112,
    );
    canvas.drawOval(platter, Paint()..color = AppColors.turquoise);
    canvas.drawOval(platter, ink);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(160, 150), width: 204, height: 84),
      Paint()..color = AppColors.cream,
    );

    if (tapsDone >= 1) {
      // Warm flatbread
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(160, 152), width: 170, height: 68),
        Paint()..color = const Color(0xFFF3C878),
      );
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(160, 152), width: 170, height: 68),
        ink,
      );
    }
    if (tapsDone >= 2) {
      for (final y in [138.0, 162.0]) {
        canvas.drawLine(Offset(90, y), Offset(230, y), ink);
        for (int i = 0; i < 4; i++) {
          final x = 112.0 + i * 32.0;
          final piece = RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(x, y), width: 28, height: 18),
            const Radius.circular(7),
          );
          canvas.drawRRect(piece, Paint()..color = const Color(0xFF8C4426));
          canvas.drawRRect(piece, ink);
        }
      }
    }
    if (tapsDone >= 3) {
      canvas.drawCircle(
        const Offset(216, 126),
        13,
        Paint()..color = AppColors.pomegranate,
      );
      canvas.drawCircle(const Offset(216, 126), 13, ink);
      canvas.drawCircle(
        const Offset(104, 126),
        10,
        Paint()..color = AppColors.olive,
      );
      canvas.drawCircle(const Offset(104, 126), 10, ink);
    }
  }

  @override
  bool shouldRepaint(covariant _CookingStagePainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.progress != progress ||
      oldDelegate.tapsDone != tapsDone ||
      oldDelegate.pulse != pulse;
}

class _KebabPlatterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width / 220, size.height / 160);
    canvas.save();
    canvas.translate((size.width - 220 * s) / 2, (size.height - 160 * s) / 2);
    canvas.scale(s, s);

    final ink = Paint()
      ..color = AppColors.warmInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawOval(
      Rect.fromCenter(center: const Offset(110, 86), width: 204, height: 112),
      Paint()..color = AppColors.turquoise,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(110, 86), width: 204, height: 112),
      ink,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(110, 84), width: 164, height: 82),
      Paint()..color = const Color(0xFFF3C878),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(110, 84), width: 164, height: 82),
      ink,
    );

    for (final y in [70.0, 96.0]) {
      canvas.drawLine(Offset(38, y), Offset(182, y), ink);
      for (int i = 0; i < 4; i++) {
        final piece = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(64.0 + i * 31.0, y),
            width: 26,
            height: 18,
          ),
          const Radius.circular(7),
        );
        canvas.drawRRect(piece, Paint()..color = const Color(0xFF8C4426));
        canvas.drawRRect(piece, ink);
      }
    }

    canvas.drawCircle(
      const Offset(164, 54),
      13,
      Paint()..color = AppColors.pomegranate,
    );
    canvas.drawCircle(const Offset(164, 54), 13, ink);
    canvas.drawCircle(
      const Offset(56, 56),
      11,
      Paint()..color = AppColors.olive,
    );
    canvas.drawCircle(const Offset(56, 56), 11, ink);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
