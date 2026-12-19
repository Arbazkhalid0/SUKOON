
import 'dart:math' as math;
import 'package:flutter/material.dart';

class HomeNightArtwork extends StatelessWidget {
  const HomeNightArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NightArtworkPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class HomeBottomWaves extends StatelessWidget {
  const HomeBottomWaves({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _WaveArtworkPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _NightArtworkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft purple atmospheric glow
    canvas.drawCircle(
      Offset(w * .5, h * .58),
      w * .47,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFF6531A4).withOpacity(.42),
            const Color(0xFF27123D).withOpacity(.16),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(w * .5, h * .58),
            radius: w * .47,
          ),
        ),
    );

    // Stars
    final stars = [
      [.10, .15, 1.5], [.21, .28, 1.1], [.31, .10, 1.3],
      [.42, .25, 1.0], [.61, .12, 1.5], [.73, .29, 1.2],
      [.84, .14, 1.4], [.91, .38, 1.0], [.16, .48, 1.0],
      [.78, .48, 1.3], [.34, .39, 1.1], [.55, .41, 1.0],
    ];

    for (final star in stars) {
      final p = Offset(w * star[0], h * star[1]);
      final radius = star[2];
      canvas.drawCircle(
        p,
        radius * 2.8,
        Paint()
          ..color = const Color(0xFFFFE9B2).withOpacity(.16)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawCircle(
        p,
        radius,
        Paint()..color = const Color(0xFFFFF4D5),
      );
    }

    // Crescent moon glow
    final moonCenter = Offset(w * .5, h * .27);
    canvas.drawCircle(
      moonCenter,
      25,
      Paint()
        ..color = const Color(0xFFFFD98B).withOpacity(.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );
    canvas.drawCircle(
      moonCenter,
      16,
      Paint()..color = const Color(0xFFFFD88A),
    );
    canvas.drawCircle(
      moonCenter.translate(8, -7),
      15,
      Paint()..color = const Color(0xFF090914),
    );

    // Mosque distant silhouette
    final mosque = Paint()
      ..color = const Color(0xFF171426);

    final skyline = Path()
      ..moveTo(0, h * .83)
      ..lineTo(0, h * .70)
      ..lineTo(w * .12, h * .70)
      ..lineTo(w * .12, h * .62)
      ..quadraticBezierTo(w * .18, h * .50, w * .24, h * .62)
      ..lineTo(w * .24, h * .70)
      ..lineTo(w * .31, h * .70)
      ..lineTo(w * .31, h * .64)
      ..quadraticBezierTo(w * .50, h * .36, w * .69, h * .64)
      ..lineTo(w * .69, h * .70)
      ..lineTo(w * .76, h * .70)
      ..lineTo(w * .76, h * .62)
      ..quadraticBezierTo(w * .82, h * .50, w * .88, h * .62)
      ..lineTo(w * .88, h * .70)
      ..lineTo(w, h * .70)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(skyline, mosque);

    // Main mosque dome
    _drawDome(
      canvas,
      Offset(w * .50, h * .64),
      w * .18,
      h * .25,
      const Color(0xFF29203C),
    );

    // Smaller domes
    _drawDome(
      canvas,
      Offset(w * .25, h * .70),
      w * .085,
      h * .15,
      const Color(0xFF251D38),
    );

    _drawDome(
      canvas,
      Offset(w * .75, h * .70),
      w * .085,
      h * .15,
      const Color(0xFF251D38),
    );

    // Minarets
    _drawMinaret(canvas, w * .12, h * .47, h * .35);
    _drawMinaret(canvas, w * .84, h * .43, h * .39);

    // Mosque warm windows
    final windowPaint = Paint()
      ..color = const Color(0xFFFFD58A).withOpacity(.8);

    for (final x in [.39, .47, .55, .63]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * x, h * .76, w * .025, h * .055),
          const Radius.circular(5),
        ),
        windowPaint,
      );
    }

    // Lanterns
    _drawLantern(canvas, Offset(w * .09, h * .44), 1);
    _drawLantern(canvas, Offset(w * .91, h * .48), .85);
  }

  void _drawDome(
    Canvas canvas,
    Offset center,
    double width,
    double height,
    Color color,
  ) {
    final path = Path()
      ..moveTo(center.dx - width, center.dy)
      ..quadraticBezierTo(
        center.dx - width * .85,
        center.dy - height * .9,
        center.dx,
        center.dy - height,
      )
      ..quadraticBezierTo(
        center.dx + width * .85,
        center.dy - height * .9,
        center.dx + width,
        center.dy,
      )
      ..close();

    canvas.drawPath(path, Paint()..color = color);
    canvas.drawLine(
      Offset(center.dx, center.dy - height),
      Offset(center.dx, center.dy - height - 10),
      Paint()
        ..color = const Color(0xFFD9B77D)
        ..strokeWidth = 1.5,
    );
  }

  void _drawMinaret(
    Canvas canvas,
    double x,
    double top,
    double height,
  ) {
    final base = top + height;
    final p = Paint()..color = const Color(0xFF211A35);

    canvas.drawRect(
      Rect.fromLTWH(x - 5, top + 16, 10, height - 16),
      p,
    );

    canvas.drawRect(
      Rect.fromLTWH(x - 9, top + 13, 18, 4),
      p,
    );

    final cap = Path()
      ..moveTo(x - 7, top + 13)
      ..lineTo(x, top)
      ..lineTo(x + 7, top + 13)
      ..close();

    canvas.drawPath(cap, p);

    canvas.drawLine(
      Offset(x, top),
      Offset(x, top - 9),
      Paint()
        ..color = const Color(0xFFD7B778)
        ..strokeWidth = 1.5,
    );

    canvas.drawRect(
      Rect.fromLTWH(x - 7, base - 4, 14, 4),
      p,
    );
  }

  void _drawLantern(Canvas canvas, Offset center, double scale) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale);

    final gold = const Color(0xFFFFD66E);

    canvas.drawCircle(
      Offset.zero,
      22,
      Paint()
        ..color = gold.withOpacity(.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 17),
    );

    final body = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-11, -15, 22, 31),
      const Radius.circular(5),
    );

    canvas.drawRRect(
      body,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0xFFB47B27),
            Color(0xFFFFE6A0),
            Color(0xFF8C581D),
          ],
        ).createShader(const Rect.fromLTWH(-11, -15, 22, 31)),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-7, -11, 14, 23),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFFF0B8),
    );

    canvas.drawLine(
      const Offset(-8, -17),
      const Offset(8, -17),
      Paint()
        ..color = gold
        ..strokeWidth = 3,
    );

    canvas.drawLine(
      Offset(0, -29),
      Offset(0, -17),
      Paint()
        ..color = gold
        ..strokeWidth = 1.5,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _NightArtworkPainter oldDelegate) => false;
}

class _WaveArtworkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final back = Path()
      ..moveTo(0, h * .40)
      ..cubicTo(w * .25, h * .10, w * .38, h * .85, w * .65, h * .48)
      ..cubicTo(w * .82, h * .25, w * .92, h * .30, w, h * .12)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      back,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF9A55E8),
            Color(0xFF42118E),
            Color(0xFF090711),
          ],
        ).createShader(Offset.zero & size),
    );

    final front = Path()
      ..moveTo(0, h * .67)
      ..cubicTo(w * .25, h * .35, w * .40, h * .95, w * .68, h * .62)
      ..cubicTo(w * .82, h * .42, w * .92, h * .55, w, h * .35)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      front,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0xFF6F24C9),
            Color(0xFF1A092E),
            Color(0xFF030308),
          ],
        ).createShader(Offset.zero & size),
    );

    final highlight = Path()
      ..moveTo(0, h * .67)
      ..cubicTo(w * .25, h * .35, w * .40, h * .95, w * .68, h * .62)
      ..cubicTo(w * .82, h * .42, w * .92, h * .55, w, h * .35);

    canvas.drawPath(
      highlight,
      Paint()
        ..color = const Color(0xFFD9B5FF).withOpacity(.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _WaveArtworkPainter oldDelegate) => false;
}
