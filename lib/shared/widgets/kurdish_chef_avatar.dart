import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../models/chef_character_config.dart';

/// Animated, cel-shaded 2D cartoon Kurdish child chef avatar rendered crisply at any size.
/// Supports live layer updates for skin, hair, expression, traditional Kurdish outfit,
/// waist sash (`Piştwên`), headwear, kitchen apron, and held cooking tool.
class KurdishChefAvatar extends StatefulWidget {
  const KurdishChefAvatar({
    super.key,
    required this.config,
    this.animate = true,
    this.size = 260,
    this.celebrateTrigger = 0,
  });

  final ChefCharacterConfig config;
  final bool animate;
  final double size;

  /// Increment this counter to trigger a joyful hop animation when changing outfits.
  final int celebrateTrigger;

  @override
  State<KurdishChefAvatar> createState() => _KurdishChefAvatarState();
}

class _KurdishChefAvatarState extends State<KurdishChefAvatar>
    with TickerProviderStateMixin {
  late final AnimationController _idleController;
  late final AnimationController _hopController;

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
    _hopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    if (widget.animate) {
      _idleController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant KurdishChefAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_idleController.isAnimating) {
      _idleController.repeat();
    } else if (!widget.animate && _idleController.isAnimating) {
      _idleController.stop();
      _idleController.value = 0;
    }
    if (widget.celebrateTrigger != oldWidget.celebrateTrigger) {
      _hopController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _idleController.dispose();
    _hopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size * 0.86,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([_idleController, _hopController]),
        builder: (context, _) {
          final t = _idleController.value;
          final breath = widget.animate ? math.sin(t * math.pi * 2) : 0.0;
          final wave = widget.animate ? math.sin(t * math.pi * 4) : 0.0;
          final isBlinking = widget.animate && t > 0.84 && t < 0.885;

          final hopArc = _hopController.value <= 0.5
              ? _hopController.value * 2
              : (1.0 - _hopController.value) * 2;
          final hop = Curves.easeOut.transform(hopArc);

          return Transform.translate(
            offset: Offset(0, -hop * (widget.size * 0.06)),
            child: Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.diagonal3Values(
                1.0 - breath * 0.014 - hop * 0.03,
                1.0 + breath * 0.022 + hop * 0.055,
                1.0,
              ),
              child: CustomPaint(
                painter: _KurdishChefPainter(
                  config: widget.config,
                  waveAngle: wave * 0.14,
                  isBlinking: isBlinking,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _KurdishChefPainter extends CustomPainter {
  const _KurdishChefPainter({
    required this.config,
    required this.waveAngle,
    required this.isBlinking,
  });

  final ChefCharacterConfig config;
  final double waveAngle;
  final bool isBlinking;

  Color _darken(Color c, [double amount = 0.22]) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  Color _lighten(Color c, [double amount = 0.20]) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Normalize onto a 220 x 260 virtual artboard for consistent proportions.
    final scale = math.min(size.width / 220, size.height / 260);
    final dx = (size.width - 220 * scale) / 2;
    final dy = (size.height - 260 * scale) / 2;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale, scale);

    final ink = Paint()
      ..color = AppColors.warmInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final thinInk = Paint()
      ..color = AppColors.warmInk.withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // 1. Hair behind head (braids / ponytail)
    _drawBackHair(canvas, ink);

    // 2. Legs / Shoes / Lower Outfit
    _drawLegsAndShoes(canvas, ink);

    // 3. Arms (waving left + tool-holding right)
    _drawWavingArm(canvas, ink);
    _drawToolArmAndProp(canvas, ink, thinInk);

    // 4. Torso / Traditional Kurdish Outfit
    _drawTorsoOutfit(canvas, ink, thinInk);

    // 5. Apron (optional)
    if (config.apronStyle != ApronStyle.none) {
      _drawApron(canvas, ink, thinInk);
    }

    // 6. Waist Sash (Piştwên)
    _drawSash(canvas, ink, thinInk);

    // 7. Neck & Head
    _drawHeadAndFace(canvas, ink, thinInk);

    // 8. Front Hair
    _drawFrontHair(canvas, ink);

    // 9. Headwear (Chef Hat / Cemedanî / Kûfik / Bandana)
    _drawHeadwear(canvas, ink, thinInk);

    canvas.restore();
  }

  void _drawBackHair(Canvas canvas, Paint ink) {
    final hairFill = Paint()..color = config.hairColor;
    final hairDark = Paint()..color = _darken(config.hairColor, 0.12);

    if (config.hairStyle == ChefHairStyle.braids) {
      for (final side in [-1.0, 1.0]) {
        final cx = 110 + side * 44;
        for (int i = 0; i < 4; i++) {
          final r = 10.5 - i * 0.8;
          final cy = 114 + i * 14.0;
          canvas.drawCircle(Offset(cx, cy), r, i.isEven ? hairFill : hairDark);
          canvas.drawCircle(Offset(cx, cy), r, ink);
        }
        // Colorful hair tie ribbon
        final tieRect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, 160), width: 18, height: 8),
          const Radius.circular(4),
        );
        canvas.drawRRect(tieRect, Paint()..color = AppColors.pomegranate);
        canvas.drawRRect(tieRect, ink);
      }
    } else if (config.hairStyle == ChefHairStyle.ponytail) {
      final path = Path()
        ..moveTo(148, 86)
        ..quadraticBezierTo(186, 90, 180, 134)
        ..quadraticBezierTo(174, 152, 162, 148)
        ..quadraticBezierTo(164, 120, 144, 108)
        ..close();
      canvas.drawPath(path, hairFill);
      canvas.drawPath(path, ink);

      final tie = RRect.fromRectAndRadius(
        Rect.fromCenter(center: const Offset(152, 92), width: 14, height: 10),
        const Radius.circular(5),
      );
      canvas.drawRRect(tie, Paint()..color = config.sashColor);
      canvas.drawRRect(tie, ink);
    } else if (config.hairStyle == ChefHairStyle.curly) {
      for (final pt in const [
        Offset(64, 96),
        Offset(60, 112),
        Offset(156, 96),
        Offset(160, 112),
        Offset(68, 124),
        Offset(152, 124),
      ]) {
        canvas.drawCircle(pt, 12, hairFill);
        canvas.drawCircle(pt, 12, ink);
      }
    }
  }

  void _drawLegsAndShoes(Canvas canvas, Paint ink) {
    // Traditional warm brown shoes
    for (final cx in [90.0, 130.0]) {
      final shoe = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, 240), width: 32, height: 18),
        const Radius.circular(9),
      );
      canvas.drawRRect(shoe, Paint()..color = const Color(0xFF8C6140));
      canvas.drawRRect(shoe, ink);
      // Shoe highlight
      canvas.drawLine(
        Offset(cx - 7, 236),
        Offset(cx + 5, 236),
        Paint()
          ..color = AppColors.cream.withValues(alpha: 0.45)
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round,
      );
    }

    if (config.outfitStyle == OutfitStyle.kirasFistan) {
      // Flowing festive Kurdish dress skirt
      final skirt = Path()
        ..moveTo(74, 180)
        ..quadraticBezierTo(54, 212, 48, 234)
        ..quadraticBezierTo(110, 244, 172, 234)
        ..quadraticBezierTo(166, 212, 146, 180)
        ..close();
      canvas.drawPath(skirt, Paint()..color = config.outfitColor);

      // Decorative golden bottom hem stripe
      final hem = Path()
        ..moveTo(52, 224)
        ..quadraticBezierTo(110, 233, 168, 224);
      canvas.drawPath(
        hem,
        Paint()
          ..color = config.outfitAccentColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round,
      );
      // Subtle diamond motifs along skirt hem
      for (int i = 0; i < 5; i++) {
        final dx = 72.0 + i * 19.0;
        final dy = 228.0 + (i == 2 ? 2.5 : (i == 1 || i == 3 ? 1.5 : 0));
        _drawMiniDiamond(canvas, Offset(dx, dy), 3.6, AppColors.cream);
      }

      // Vertical shading fold
      canvas.drawPath(
        Path()
          ..moveTo(92, 192)
          ..quadraticBezierTo(84, 212, 82, 232),
        Paint()
          ..color = _darken(config.outfitColor, 0.16)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
      canvas.drawPath(
        Path()
          ..moveTo(128, 192)
          ..quadraticBezierTo(136, 212, 138, 232),
        Paint()
          ..color = _darken(config.outfitColor, 0.16)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
      canvas.drawPath(skirt, ink);
    } else {
      // Classic baggy Kurdish şalwar trousers
      final pantsColor = config.outfitStyle == OutfitStyle.newrozTunic
          ? _darken(config.outfitColor, 0.12)
          : const Color(0xFFBFA581);

      for (final side in [-1.0, 1.0]) {
        final cx = 110 + side * 21;
        final leg = Path()
          ..moveTo(cx - 21, 186)
          ..quadraticBezierTo(cx - 28, 214, cx - 15, 233)
          ..lineTo(cx + 15, 233)
          ..quadraticBezierTo(cx + 28, 214, cx + 21, 186)
          ..close();
        canvas.drawPath(leg, Paint()..color = pantsColor);
        canvas.drawPath(leg, ink);
        // Ankle cuff fold
        final cuff = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, 231), width: 26, height: 8),
          const Radius.circular(4),
        );
        canvas.drawRRect(cuff, Paint()..color = _darken(pantsColor, 0.12));
        canvas.drawRRect(cuff, ink);
      }
    }
  }

  void _drawWavingArm(Canvas canvas, Paint ink) {
    canvas.save();
    canvas.translate(70, 146);
    canvas.rotate(-0.55 + waveAngle);

    // Cream shirt sleeve
    final sleeve = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-36, -12, 42, 24),
      const Radius.circular(12),
    );
    canvas.drawRRect(sleeve, Paint()..color = AppColors.cream);
    canvas.drawRRect(sleeve, ink);

    // Cute hand waving
    canvas.drawCircle(
      const Offset(-40, 0),
      11.5,
      Paint()..color = config.skinColor,
    );
    canvas.drawCircle(const Offset(-40, 0), 11.5, ink);
    // Thumb
    canvas.drawCircle(
      const Offset(-35, -10),
      5,
      Paint()..color = config.skinColor,
    );
    canvas.drawCircle(const Offset(-35, -10), 5, ink);
    canvas.restore();
  }

  void _drawToolArmAndProp(Canvas canvas, Paint ink, Paint thinInk) {
    canvas.save();
    canvas.translate(150, 146);
    canvas.rotate(0.42 - waveAngle * 0.45);

    // Sleeve
    final sleeve = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-6, -12, 42, 24),
      const Radius.circular(12),
    );
    canvas.drawRRect(sleeve, Paint()..color = AppColors.cream);
    canvas.drawRRect(sleeve, ink);

    // Prop drawn behind fingers
    canvas.save();
    canvas.translate(40, -4);
    canvas.rotate(-0.35);
    _drawHeldTool(canvas, ink, thinInk);
    canvas.restore();

    // Hand
    canvas.drawCircle(
      const Offset(40, 0),
      11.5,
      Paint()..color = config.skinColor,
    );
    canvas.drawCircle(const Offset(40, 0), 11.5, ink);
    canvas.restore();
  }

  void _drawHeldTool(Canvas canvas, Paint ink, Paint thinInk) {
    switch (config.heldTool) {
      case ChefTool.woodenSpoon:
        final handle = RRect.fromRectAndRadius(
          const Rect.fromLTWH(-4.5, -36, 9, 54),
          const Radius.circular(4),
        );
        canvas.drawRRect(handle, Paint()..color = const Color(0xFFC58A52));
        canvas.drawRRect(handle, ink);
        final bowl = Rect.fromCenter(
          center: const Offset(0, -46),
          width: 24,
          height: 30,
        );
        canvas.drawOval(bowl, Paint()..color = const Color(0xFFD99E64));
        canvas.drawOval(bowl, ink);
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(0, -47), width: 13, height: 17),
          Paint()..color = const Color(0xFFB37942),
        );
        break;
      case ChefTool.copperTeapot:
        // Cozy copper çaydank teapot
        final body = Rect.fromCenter(
          center: const Offset(6, -12),
          width: 34,
          height: 30,
        );
        // Handle loop
        canvas.drawArc(
          Rect.fromCenter(center: const Offset(22, -14), width: 18, height: 22),
          -math.pi / 2,
          math.pi,
          false,
          Paint()
            ..color = AppColors.warmInk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4.2,
        );
        // Spout
        final spout = Path()
          ..moveTo(-9, -10)
          ..quadraticBezierTo(-22, -16, -20, -28)
          ..lineTo(-14, -28)
          ..quadraticBezierTo(-13, -18, -7, -18)
          ..close();
        canvas.drawPath(spout, Paint()..color = const Color(0xFFD98746));
        canvas.drawPath(spout, ink);
        canvas.drawOval(body, Paint()..color = const Color(0xFFE0914A));
        canvas.drawOval(body, ink);
        // Lid & knob
        final lid = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(6, -27), width: 22, height: 8),
          const Radius.circular(4),
        );
        canvas.drawRRect(lid, Paint()..color = AppColors.saffron);
        canvas.drawRRect(lid, ink);
        canvas.drawCircle(
          const Offset(6, -34),
          4.5,
          Paint()..color = AppColors.saffronLight,
        );
        canvas.drawCircle(const Offset(6, -34), 4.5, ink);
        break;
      case ChefTool.flatbreadPaddle:
        final handle = RRect.fromRectAndRadius(
          const Rect.fromLTWH(-4, -24, 8, 42),
          const Radius.circular(4),
        );
        canvas.drawRRect(handle, Paint()..color = const Color(0xFF9F6A3B));
        canvas.drawRRect(handle, ink);
        final paddle = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(0, -40), width: 32, height: 34),
          const Radius.circular(12),
        );
        canvas.drawRRect(paddle, Paint()..color = const Color(0xFFC98E54));
        canvas.drawRRect(paddle, ink);
        // Golden flatbread resting on top
        canvas.drawCircle(
          const Offset(0, -41),
          12,
          Paint()..color = const Color(0xFFF3C878),
        );
        canvas.drawCircle(const Offset(0, -41), 12, thinInk);
        canvas.drawCircle(
          const Offset(-4, -44),
          1.8,
          Paint()..color = const Color(0xFFB37942),
        );
        canvas.drawCircle(
          const Offset(4, -38),
          2.0,
          Paint()..color = const Color(0xFFB37942),
        );
        break;
      case ChefTool.goldenWhisk:
        final handle = RRect.fromRectAndRadius(
          const Rect.fromLTWH(-5, -24, 10, 42),
          const Radius.circular(5),
        );
        canvas.drawRRect(handle, Paint()..color = AppColors.saffron);
        canvas.drawRRect(handle, ink);
        for (final w in [24.0, 14.0, 6.0]) {
          canvas.drawOval(
            Rect.fromCenter(center: const Offset(0, -43), width: w, height: 38),
            Paint()
              ..color = AppColors.warmInk
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.6,
          );
        }
        break;
    }
  }

  void _drawTorsoOutfit(Canvas canvas, Paint ink, Paint thinInk) {
    final shirt = RRect.fromRectAndRadius(
      Rect.fromCenter(center: const Offset(110, 162), width: 78, height: 64),
      const Radius.circular(20),
    );
    canvas.drawRRect(shirt, Paint()..color = AppColors.cream);
    canvas.drawRRect(shirt, ink);

    // Traditional buttoned vest/tunic overlay
    if (config.outfitStyle == OutfitStyle.newrozTunic) {
      final tunic = Path()
        ..moveTo(71, 132)
        ..lineTo(149, 132)
        ..quadraticBezierTo(156, 174, 148, 198)
        ..lineTo(72, 198)
        ..quadraticBezierTo(64, 174, 71, 132)
        ..close();
      canvas.drawPath(tunic, Paint()..color = config.outfitColor);
      // Golden center embroidery placket
      canvas.drawRect(
        const Rect.fromLTWH(102, 132, 16, 48),
        Paint()..color = config.outfitAccentColor,
      );
      canvas.drawPath(tunic, ink);
      for (int i = 0; i < 3; i++) {
        canvas.drawCircle(
          Offset(110, 144 + i * 11.0),
          3.2,
          Paint()..color = AppColors.cream,
        );
      }
    } else {
      // Split Kurdish embroidered vest (`Çoxe` / `Sukma`)
      for (final side in [-1.0, 1.0]) {
        final vest = Path()
          ..moveTo(110 + side * 6, 132)
          ..lineTo(110 + side * 38, 132)
          ..quadraticBezierTo(
            110 + side * 43,
            162,
            110 + side * 36,
            190,
          )
          ..lineTo(110 + side * 8, 190)
          ..close();
        canvas.drawPath(vest, Paint()..color = config.outfitColor);
        canvas.drawPath(vest, ink);

        // Golden embroidered trim border
        canvas.drawLine(
          Offset(110 + side * 12, 138),
          Offset(110 + side * 12, 174),
          Paint()
            ..color = config.outfitAccentColor
            ..strokeWidth = 3.2
            ..strokeCap = StrokeCap.round,
        );
        // Tiny golden motif dots
        _drawMiniDiamond(
          canvas,
          Offset(110 + side * 24, 152),
          4.5,
          config.outfitAccentColor,
        );
      }

      // Cream center collar buttons
      for (int i = 0; i < 2; i++) {
        canvas.drawCircle(
          Offset(110, 146 + i * 12.0),
          2.6,
          Paint()..color = AppColors.saffronDark,
        );
        canvas.drawCircle(Offset(110, 146 + i * 12.0), 2.6, thinInk);
      }
    }
  }

  void _drawApron(Canvas canvas, Paint ink, Paint thinInk) {
    final apronRect = RRect.fromRectAndCorners(
      const Rect.fromLTWH(80, 180, 60, 42),
      bottomLeft: const Radius.circular(14),
      bottomRight: const Radius.circular(14),
      topLeft: const Radius.circular(4),
      topRight: const Radius.circular(4),
    );
    canvas.drawRRect(apronRect, Paint()..color = config.apronColor);

    if (config.apronStyle == ApronStyle.pocket) {
      final pocket = RRect.fromRectAndCorners(
        const Rect.fromLTWH(94, 194, 32, 20),
        bottomLeft: const Radius.circular(8),
        bottomRight: const Radius.circular(8),
      );
      canvas.drawRRect(pocket, Paint()..color = _lighten(config.apronColor, 0.08));
      canvas.drawRRect(pocket, thinInk);
    } else if (config.apronStyle == ApronStyle.embroidered) {
      for (int i = 0; i < 4; i++) {
        _drawMiniDiamond(
          canvas,
          Offset(91.0 + i * 12.5, 208),
          4.6,
          i.isEven ? AppColors.saffron : AppColors.turquoise,
        );
      }
    } else if (config.apronStyle == ApronStyle.striped) {
      canvas.save();
      canvas.clipRRect(apronRect);
      for (int i = 0; i < 5; i++) {
        canvas.drawRect(
          Rect.fromLTWH(82.0 + i * 14, 180, 6, 44),
          Paint()..color = _darken(config.apronColor, 0.18),
        );
      }
      canvas.restore();
    }

    canvas.drawRRect(apronRect, ink);
  }

  void _drawSash(Canvas canvas, Paint ink, Paint thinInk) {
    // Draped traditional waist sash (`Piştwên`)
    final sash = RRect.fromRectAndRadius(
      const Rect.fromLTWH(70, 171, 80, 19),
      const Radius.circular(8),
    );
    canvas.drawRRect(sash, Paint()..color = config.sashColor);

    if (config.sashStyle == SashStyle.kilimDiamond) {
      for (int i = 0; i < 5; i++) {
        _drawMiniDiamond(
          canvas,
          Offset(82.0 + i * 14.0, 180.5),
          4.5,
          AppColors.saffronLight,
        );
      }
    } else if (config.sashStyle == SashStyle.goldenStripe) {
      canvas.drawLine(
        const Offset(74, 177),
        const Offset(146, 177),
        Paint()
          ..color = AppColors.saffronLight
          ..strokeWidth = 3,
      );
      canvas.drawLine(
        const Offset(74, 184),
        const Offset(146, 184),
        Paint()
          ..color = AppColors.saffronLight
          ..strokeWidth = 3,
      );
    } else if (config.sashStyle == SashStyle.festiveFringe) {
      // Draped side knot tail with fringe
      final tail = RRect.fromRectAndRadius(
        const Rect.fromLTWH(78, 182, 16, 26),
        const Radius.circular(4),
      );
      canvas.drawRRect(tail, Paint()..color = config.sashColor);
      canvas.drawRRect(tail, ink);
      for (int i = 0; i < 4; i++) {
        canvas.drawLine(
          Offset(81.0 + i * 3.5, 208),
          Offset(81.0 + i * 3.5, 214),
          thinInk,
        );
      }
    }
    canvas.drawRRect(sash, ink);
  }

  void _drawHeadAndFace(Canvas canvas, Paint ink, Paint thinInk) {
    // Neck
    final neck = RRect.fromRectAndRadius(
      const Rect.fromLTWH(100, 122, 20, 18),
      const Radius.circular(6),
    );
    canvas.drawRRect(neck, Paint()..color = _darken(config.skinColor, 0.06));
    canvas.drawRRect(neck, ink);

    // Ears
    for (final ex in [66.0, 154.0]) {
      canvas.drawCircle(Offset(ex, 102), 11, Paint()..color = config.skinColor);
      canvas.drawCircle(Offset(ex, 102), 11, ink);
      canvas.drawCircle(
        Offset(ex, 102),
        5,
        Paint()..color = _darken(config.skinColor, 0.14),
      );
    }

    // Face
    final face = Rect.fromCenter(
      center: const Offset(110, 96),
      width: 90,
      height: 82,
    );
    canvas.drawOval(face, Paint()..color = config.skinColor);
    canvas.drawOval(face, ink);

    // Rosy cheeks
    final blush = Paint()
      ..color = AppColors.pomegranateLight.withValues(alpha: 0.45);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(83, 109), width: 16, height: 10),
      blush,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(137, 109), width: 16, height: 10),
      blush,
    );

    // Eyes
    for (int i = 0; i < 2; i++) {
      final ex = i == 0 ? 92.0 : 128.0;
      final winkRight = i == 1 && config.expression == ChefExpression.wink;
      if (isBlinking || winkRight) {
        canvas.drawArc(
          Rect.fromCenter(center: Offset(ex, 99), width: 18, height: 12),
          math.pi,
          math.pi,
          false,
          Paint()
            ..color = AppColors.warmInk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3.4
            ..strokeCap = StrokeCap.round,
        );
      } else {
        // White sclera
        canvas.drawOval(
          Rect.fromCenter(center: Offset(ex, 98), width: 20, height: 22),
          Paint()..color = AppColors.white,
        );
        canvas.drawOval(
          Rect.fromCenter(center: Offset(ex, 98), width: 20, height: 22),
          thinInk,
        );
        // Warm iris
        canvas.drawCircle(
          Offset(ex, 99),
          7.2,
          Paint()..color = const Color(0xFF4F2E1C),
        );
        // Sparkling catchlights
        canvas.drawCircle(
          Offset(ex - 2.6, 95.5),
          2.8,
          Paint()..color = AppColors.white,
        );
        canvas.drawCircle(
          Offset(ex + 2.8, 102),
          1.4,
          Paint()..color = AppColors.white,
        );
      }
    }

    // Soft eyebrows
    final browPaint = Paint()
      ..color = config.hairColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.8
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: const Offset(92, 84), width: 18, height: 8),
      math.pi * 1.15,
      math.pi * 0.7,
      false,
      browPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: const Offset(128, 84), width: 18, height: 8),
      math.pi * 1.15,
      math.pi * 0.7,
      false,
      browPaint,
    );

    // Cute nose
    canvas.drawArc(
      Rect.fromCenter(center: const Offset(110, 104), width: 8, height: 6),
      0.15,
      math.pi - 0.3,
      false,
      thinInk,
    );

    // Joyful mouth
    if (config.expression == ChefExpression.grin) {
      final mouth = Path()
        ..moveTo(96, 113)
        ..quadraticBezierTo(110, 134, 124, 113)
        ..close();
      canvas.drawPath(mouth, Paint()..color = const Color(0xFF8C3328));
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(110, 122), width: 14, height: 8),
        Paint()..color = AppColors.pomegranateLight,
      );
      canvas.drawLine(
        const Offset(99, 114),
        const Offset(121, 114),
        Paint()
          ..color = AppColors.white
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(mouth, ink);
    } else {
      canvas.drawArc(
        Rect.fromCenter(center: const Offset(110, 112), width: 26, height: 18),
        0.15,
        math.pi - 0.3,
        false,
        Paint()
          ..color = AppColors.warmInk
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  void _drawFrontHair(Canvas canvas, Paint ink) {
    final hairFill = Paint()..color = config.hairColor;
    final bangs = Path()
      ..moveTo(64, 92)
      ..quadraticBezierTo(68, 56, 110, 56)
      ..quadraticBezierTo(152, 56, 156, 92)
      ..quadraticBezierTo(142, 74, 128, 76)
      ..quadraticBezierTo(120, 68, 108, 77)
      ..quadraticBezierTo(96, 68, 86, 77)
      ..quadraticBezierTo(74, 74, 64, 92)
      ..close();
    canvas.drawPath(bangs, hairFill);
    canvas.drawPath(bangs, ink);
  }

  void _drawHeadwear(Canvas canvas, Paint ink, Paint thinInk) {
    switch (config.headwearStyle) {
      case HeadwearStyle.chefHat:
        // Puffy tilted 2D cartoon chef hat
        final puffFill = Paint()..color = config.headwearColor;
        for (final circle in const [
          Offset(84, 42),
          Offset(110, 32),
          Offset(136, 42),
        ]) {
          canvas.drawCircle(circle, 24, puffFill);
          canvas.drawCircle(circle, 24, ink);
        }
        // Soft inner fill covering overlaps
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(110, 44), width: 78, height: 34),
          puffFill,
        );
        // Glossy top shine
        canvas.drawArc(
          Rect.fromCenter(center: const Offset(104, 24), width: 32, height: 18),
          math.pi * 1.1,
          math.pi * 0.7,
          false,
          Paint()
            ..color = AppColors.white.withValues(alpha: 0.7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round,
        );
        // Hat band
        final band = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(110, 62), width: 82, height: 22),
          const Radius.circular(8),
        );
        canvas.drawRRect(band, puffFill);
        canvas.drawRRect(band, ink);
        break;

      case HeadwearStyle.cemedani:
        // Respectful joyful patterned Kurdish wrap (`Cemedanî`)
        final wrap = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(110, 58), width: 96, height: 34),
          const Radius.circular(18),
        );
        canvas.drawRRect(wrap, Paint()..color = config.headwearColor);
        // Diagonal subtle white diamond checks
        canvas.save();
        canvas.clipRRect(wrap);
        for (int i = 0; i < 6; i++) {
          _drawMiniDiamond(
            canvas,
            Offset(72.0 + i * 16, 58),
            5.5,
            AppColors.cream,
          );
        }
        canvas.restore();
        canvas.drawRRect(wrap, ink);
        // Draped side tail
        final tail = Path()
          ..moveTo(150, 62)
          ..quadraticBezierTo(170, 74, 168, 96)
          ..lineTo(154, 96)
          ..quadraticBezierTo(154, 80, 144, 70)
          ..close();
        canvas.drawPath(tail, Paint()..color = config.headwearColor);
        canvas.drawPath(tail, ink);
        break;

      case HeadwearStyle.kufikCap:
        // Festive golden embroidered traditional cap with coin charms
        final cap = Path()
          ..moveTo(68, 70)
          ..quadraticBezierTo(68, 34, 110, 34)
          ..quadraticBezierTo(152, 34, 152, 70)
          ..close();
        canvas.drawPath(cap, Paint()..color = config.headwearColor);
        canvas.drawPath(cap, ink);
        // Trim rim
        final rim = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(110, 68), width: 88, height: 12),
          const Radius.circular(6),
        );
        canvas.drawRRect(rim, Paint()..color = AppColors.saffronDark);
        canvas.drawRRect(rim, ink);
        // Hanging tiny golden coin charms
        for (int i = 0; i < 5; i++) {
          final cx = 78.0 + i * 16.0;
          canvas.drawCircle(
            Offset(cx, 78),
            4.5,
            Paint()..color = AppColors.saffronLight,
          );
          canvas.drawCircle(Offset(cx, 78), 4.5, thinInk);
        }
        break;

      case HeadwearStyle.bandana:
        final band = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(110, 66), width: 92, height: 16),
          const Radius.circular(8),
        );
        canvas.drawRRect(band, Paint()..color = config.headwearColor);
        for (int i = 0; i < 5; i++) {
          _drawMiniDiamond(
            canvas,
            Offset(80.0 + i * 15, 66),
            3.8,
            AppColors.cream,
          );
        }
        canvas.drawRRect(band, ink);
        // Side bow knot
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(158, 60), width: 16, height: 10),
          Paint()..color = config.headwearColor,
        );
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(158, 60), width: 16, height: 10),
          ink,
        );
        break;
    }
  }

  void _drawMiniDiamond(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
  ) {
    final p = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..lineTo(center.dx + radius * 0.85, center.dy)
      ..lineTo(center.dx, center.dy + radius)
      ..lineTo(center.dx - radius * 0.85, center.dy)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _KurdishChefPainter oldDelegate) {
    return oldDelegate.config != config ||
        oldDelegate.waveAngle != waveAngle ||
        oldDelegate.isBlinking != isBlinking;
  }
}
