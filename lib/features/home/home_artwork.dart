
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

    // Full dark night background
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF080612),
            Color(0xFF17102B),
            Color(0xFF090711),
          ],
        ).createShader(Offset.zero & size),
    );

    // Purple atmospheric glow
    canvas.drawCircle(
      Offset(w * .5, h * .62),
      w * .55,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFF7439C5).withOpacity(.42),
            const Color(0xFF34165D).withOpacity(.18),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(w * .5, h * .62),
            radius: w * .55,
          ),
        ),
    );

    // Stars
    final stars = [
      [.08, .13, 1.5],
      [.19, .24, 1.0],
      [.30, .11, 1.2],
      [.41, .30, 1.0],
      [.62, .13, 1.4],
      [.74, .24, 1.2],
      [.88, .12, 1.4],
      [.94, .39, 1.0],
      [.14, .43, 1.1],
      [.82, .43, 1.2],
      [.35, .40, 1.0],
      [.57, .38, 1.0],
    ];

    for (final star in stars) {
      final point = Offset(w * star[0], h * star[1]);

      canvas.drawCircle(
        point,
        star[2] * 3,
        Paint()
          ..color = const Color(0xFFFFE7B0).withOpacity(.25)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );

      canvas.drawCircle(
        point,
        star[2],
        Paint()..color = const Color(0xFFFFF1D0),
      );
    }

    // Crescent moon
    final moon = Offset(w * .72, h * .22);

    canvas.drawCircle(
      moon,
      28,
      Paint()
        ..color = const Color(0xFFFFD78B).withOpacity(.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 19),
    );

    canvas.drawCircle(
      moon,
      17,
      Paint()..color = const Color(0xFFFFD98D),
    );

    canvas.drawCircle(
      moon.translate(8, -7),
      16,
      Paint()..color = const Color(0xFF110C20),
    );

    // Distant mosque skyline
    final skyline = Path()
      ..moveTo(0, h * .86)
      ..lineTo(0, h * .72)
      ..lineTo(w * .10, h * .72)
      ..lineTo(w * .10, h * .64)
      ..quadraticBezierTo(w * .17, h * .48, w * .24, h * .64)
      ..lineTo(w * .24, h * .72)
      ..lineTo(w * .30, h * .72)
      ..lineTo(w * .30, h * .67)
      ..quadraticBezierTo(w * .50, h * .34, w * .70, h * .67)
      ..lineTo(w * .70, h * .72)
      ..lineTo(w * .76, h * .72)
      ..lineTo(w * .76, h * .64)
      ..quadraticBezierTo(w * .83, h * .48, w * .90, h * .64)
      ..lineTo(w * .90, h * .72)
      ..lineTo(w, h * .72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      skyline,
      Paint()..color = const Color(0xFF100C20),
    );

    // Main dome
    _drawDome(
      canvas,
      Offset(w * .50, h * .72),
      w * .20,
      h * .32,
      const Color(0xFF211735),
    );

    // Side domes
    _drawDome(
      canvas,
      Offset(w * .25, h * .76),
      w * .09,
      h * .17,
      const Color(0xFF1D1530),
    );

    _drawDome(
      canvas,
      Offset(w * .75, h * .76),
      w * .09,
      h * .17,
      const Color(0xFF1D1530),
    );

    // Minarets
    _drawMinaret(canvas, w * .12, h * .48, h * .40);
    _drawMinaret(canvas, w * .88, h * .48, h * .40);

    // Warm mosque windows
    for (final x in [.40, .47, .54, .61]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * x, h * .80, w * .025, h * .055),
          const Radius.circular(5),
        ),
        Paint()..color = const Color(0xFFFFD68A),
      );
    }

    // Hanging lanterns
    _drawLantern(canvas, Offset(w * .09, h * .43), .95);
    _drawLantern(canvas, Offset(w * .91, h * .45), .85);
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
        ..color = const Color(0xFFD8B778)
        ..strokeWidth = 1.5,
    );
  }

  void _drawMinaret(Canvas canvas, double x, double top, double height) {
    final base = top + height;
    final paint = Paint()..color = const Color(0xFF211832);

    canvas.drawRect(
      Rect.fromLTWH(x - 5, top + 16, 10, height - 16),
      paint,
    );

    canvas.drawRect(
      Rect.fromLTWH(x - 9, top + 13, 18, 4),
      paint,
    );

    final cap = Path()
      ..moveTo(x - 7, top + 13)
      ..lineTo(x, top)
      ..lineTo(x + 7, top + 13)
      ..close();

    canvas.drawPath(cap, paint);

    canvas.drawLine(
      Offset(x, top),
      Offset(x, top - 9),
      Paint()
        ..color = const Color(0xFFD7B778)
        ..strokeWidth = 1.5,
    );

    canvas.drawRect(
      Rect.fromLTWH(x - 7, base - 4, 14, 4),
      paint,
    );
  }

  void _drawLantern(Canvas canvas, Offset center, double scale) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale);

    const gold = Color(0xFFFFD66E);

    canvas.drawCircle(
      Offset.zero,
      23,
      Paint()
        ..color = gold.withOpacity(.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 17),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-11, -15, 22, 31),
        const Radius.circular(5),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0xFF9C641F),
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
      const Offset(0, -29),
      const Offset(0, -17),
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
