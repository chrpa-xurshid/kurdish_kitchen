import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../models/restaurant_station.dart';

/// Crisp original 2D cartoon vector badges for every kitchen & dining station.
/// Avoids random emojis and stays razor-sharp at any DPI.
class StationBadgeIcon extends StatelessWidget {
  const StationBadgeIcon({
    super.key,
    required this.kind,
    this.size = 34,
  });

  final StationKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _StationBadgePainter(kind)),
    );
  }
}

class _StationBadgePainter extends CustomPainter {
  const _StationBadgePainter(this.kind);

  final StationKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 40.0;
    canvas.save();
    canvas.scale(s, s);

    final ink = Paint()
      ..color = AppColors.warmInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (kind) {
      case StationKind.clayOven:
        // Cozy arched clay tandoor oven with warm glowing fire
        final dome = Path()
          ..moveTo(6, 33)
          ..quadraticBezierTo(6, 10, 20, 8)
          ..quadraticBezierTo(34, 10, 34, 33)
          ..close();
        canvas.drawPath(dome, Paint()..color = AppColors.terracotta);
        canvas.drawPath(dome, ink);
        final arch = Path()
          ..moveTo(13, 33)
          ..quadraticBezierTo(13, 19, 20, 18)
          ..quadraticBezierTo(27, 19, 27, 33)
          ..close();
        canvas.drawPath(arch, Paint()..color = AppColors.saffron);
        canvas.drawPath(arch, ink);
        // Inner flame
        canvas.drawCircle(
          const Offset(20, 28),
          4.2,
          Paint()..color = AppColors.pomegranate,
        );
        canvas.drawCircle(
          const Offset(20, 29),
          2.2,
          Paint()..color = AppColors.saffronLight,
        );
        break;

      case StationKind.copperPot:
        // Shining copper dolma pot with handles and steam lid
        canvas.drawLine(
          const Offset(6, 20),
          const Offset(10, 20),
          ink,
        );
        canvas.drawLine(
          const Offset(30, 20),
          const Offset(34, 20),
          ink,
        );
        final pot = RRect.fromRectAndCorners(
          const Rect.fromLTWH(9, 17, 22, 16),
          bottomLeft: const Radius.circular(8),
          bottomRight: const Radius.circular(8),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        );
        canvas.drawRRect(pot, Paint()..color = const Color(0xFFDF8B49));
        canvas.drawRRect(pot, ink);
        final lid = RRect.fromRectAndRadius(
          const Rect.fromLTWH(7, 13, 26, 6),
          const Radius.circular(3),
        );
        canvas.drawRRect(lid, Paint()..color = AppColors.saffron);
        canvas.drawRRect(lid, ink);
        canvas.drawCircle(
          const Offset(20, 10),
          3.2,
          Paint()..color = AppColors.saffronLight,
        );
        canvas.drawCircle(const Offset(20, 10), 3.2, ink);
        break;

      case StationKind.teaSamovar:
        // Kurdish brass çay samovar / teapot
        canvas.drawArc(
          Rect.fromCenter(center: const Offset(28, 22), width: 12, height: 14),
          -math.pi / 2,
          math.pi,
          false,
          ink,
        );
        final spout = Path()
          ..moveTo(11, 24)
          ..quadraticBezierTo(4, 20, 5, 13)
          ..lineTo(10, 13)
          ..quadraticBezierTo(9, 18, 13, 19)
          ..close();
        canvas.drawPath(spout, Paint()..color = AppColors.saffron);
        canvas.drawPath(spout, ink);
        final body = Rect.fromCenter(
          center: const Offset(20, 23),
          width: 19,
          height: 18,
        );
        canvas.drawOval(body, Paint()..color = const Color(0xFFE59D42));
        canvas.drawOval(body, ink);
        final top = RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 11, 12, 5),
          const Radius.circular(2.5),
        );
        canvas.drawRRect(top, Paint()..color = AppColors.pomegranate);
        canvas.drawRRect(top, ink);
        break;

      case StationKind.prepBoard:
        // Cozy wooden cutting board with fresh green herbs & lemon slice
        final board = RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 13, 28, 19),
          const Radius.circular(6),
        );
        canvas.drawRRect(board, Paint()..color = const Color(0xFFD5A168));
        canvas.drawRRect(board, ink);
        // Handle hole
        canvas.drawCircle(
          const Offset(30, 22.5),
          2.2,
          Paint()..color = AppColors.cream,
        );
        // Fresh herb leaf & lemon
        canvas.drawOval(
          const Rect.fromLTWH(10, 17, 10, 6),
          Paint()..color = AppColors.olive,
        );
        canvas.drawOval(const Rect.fromLTWH(10, 17, 10, 6), ink);
        canvas.drawCircle(
          const Offset(21, 24),
          4.8,
          Paint()..color = AppColors.saffronLight,
        );
        canvas.drawCircle(const Offset(21, 24), 4.8, ink);
        break;

      case StationKind.kebabGrill:
        // Cozy ember grill with skewer
        final tray = RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 22, 28, 10),
          const Radius.circular(4),
        );
        canvas.drawRRect(tray, Paint()..color = AppColors.warmInkSoft);
        canvas.drawRRect(tray, ink);
        // Skewer line
        canvas.drawLine(const Offset(5, 16), const Offset(35, 12), ink);
        for (int i = 0; i < 3; i++) {
          final x = 11.0 + i * 7.5;
          final y = 15.2 - i * 1.0;
          final color =
              i == 1 ? AppColors.pomegranate : const Color(0xFF9C512E);
          canvas.drawCircle(Offset(x, y), 3.8, Paint()..color = color);
          canvas.drawCircle(Offset(x, y), 3.8, ink);
        }
        // Embers glow
        for (final ex in [12.0, 20.0, 28.0]) {
          canvas.drawCircle(
            Offset(ex, 27),
            2.6,
            Paint()..color = AppColors.saffron,
          );
        }
        break;

      case StationKind.diningTable:
        // Wooden table with turquoise ceramic plate
        final legL = RRect.fromRectAndRadius(
          const Rect.fromLTWH(10, 21, 4.5, 13),
          const Radius.circular(2),
        );
        final legR = RRect.fromRectAndRadius(
          const Rect.fromLTWH(25.5, 21, 4.5, 13),
          const Radius.circular(2),
        );
        canvas.drawRRect(legL, Paint()..color = const Color(0xFFA66B3E));
        canvas.drawRRect(legL, ink);
        canvas.drawRRect(legR, Paint()..color = const Color(0xFFA66B3E));
        canvas.drawRRect(legR, ink);
        final top = RRect.fromRectAndRadius(
          const Rect.fromLTWH(5, 16, 30, 8),
          const Radius.circular(4),
        );
        canvas.drawRRect(top, Paint()..color = const Color(0xFFC98A54));
        canvas.drawRRect(top, ink);
        // Little turquoise bowl on top
        canvas.drawOval(
          const Rect.fromLTWH(14, 11, 12, 7),
          Paint()..color = AppColors.turquoise,
        );
        canvas.drawOval(const Rect.fromLTWH(14, 11, 12, 7), ink);
        break;

      case StationKind.servingCounter:
        // Golden cartoon service bell
        canvas.drawArc(
          Rect.fromCenter(center: const Offset(20, 26), width: 24, height: 24),
          math.pi,
          math.pi,
          false,
          Paint()..color = AppColors.saffron,
        );
        canvas.drawArc(
          Rect.fromCenter(center: const Offset(20, 26), width: 24, height: 24),
          math.pi,
          math.pi,
          false,
          ink,
        );
        final base = RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 26, 28, 6),
          const Radius.circular(3),
        );
        canvas.drawRRect(base, Paint()..color = AppColors.saffronDark);
        canvas.drawRRect(base, ink);
        canvas.drawCircle(
          const Offset(20, 12),
          3.2,
          Paint()..color = AppColors.saffronLight,
        );
        canvas.drawCircle(const Offset(20, 12), 3.2, ink);
        break;

      case StationKind.lanternDecor:
        // Hanging glowing brass Kurdish lantern
        canvas.drawLine(const Offset(20, 4), const Offset(20, 10), ink);
        final cap = Path()
          ..moveTo(13, 15)
          ..lineTo(20, 9)
          ..lineTo(27, 15)
          ..close();
        canvas.drawPath(cap, Paint()..color = AppColors.saffronDark);
        canvas.drawPath(cap, ink);
        final glass = RRect.fromRectAndRadius(
          const Rect.fromLTWH(12, 15, 16, 16),
          const Radius.circular(5),
        );
        canvas.drawRRect(glass, Paint()..color = AppColors.saffronLight);
        canvas.drawRRect(glass, ink);
        canvas.drawCircle(
          const Offset(20, 23),
          3.5,
          Paint()..color = AppColors.white,
        );
        final foot = RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 31, 12, 4),
          const Radius.circular(2),
        );
        canvas.drawRRect(foot, Paint()..color = AppColors.saffronDark);
        canvas.drawRRect(foot, ink);
        break;
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _StationBadgePainter oldDelegate) =>
      oldDelegate.kind != kind;
}
