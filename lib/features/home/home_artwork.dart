import 'package:flutter/material.dart';

class HomeNightArtwork extends StatefulWidget {
  const HomeNightArtwork({super.key});

  @override
  State<HomeNightArtwork> createState() => _HomeNightArtworkState();
}

class _HomeNightArtworkState extends State<HomeNightArtwork>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final scale = 1.015 + (_controller.value * .025);
          final glow = .08 + (_controller.value * .08);
          return Stack(
            fit: StackFit.expand,
            children: [
              Transform.scale(
                scale: scale,
                child: Image.asset(
                  'assets/images/header_mihrab.jpg',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder: (context, error, stackTrace) =>
                      const ColoredBox(color: Color(0xFF080612)),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(.12),
                      Colors.transparent,
                      const Color(0xFF080612).withOpacity(.18),
                    ],
                    stops: const [0, .62, 1],
                  ),
                ),
              ),
              Positioned(
                top: 110,
                left: 0,
                right: 0,
                height: 150,
                child: Opacity(
                  opacity: glow,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [Color(0xFFB66BFF), Colors.transparent],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class HomeBottomWaves extends StatefulWidget {
  const HomeBottomWaves({super.key});

  @override
  State<HomeBottomWaves> createState() => _HomeBottomWavesState();
}

class _HomeBottomWavesState extends State<HomeBottomWaves>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => CustomPaint(
        painter: _WaveArtworkPainter(_controller.value),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _WaveArtworkPainter extends CustomPainter {
  _WaveArtworkPainter(this.phase);

  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shift = (phase - .5) * 16;

    final back = Path()
      ..moveTo(0, h * (.43 + phase * .035))
      ..cubicTo(w * .22, h * .04, w * .40, h * .90,
          w * .67, h * (.46 + phase * .03))
      ..cubicTo(w * .82, h * .20, w * .93, h * .34, w, h * .12)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      back,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF9A55E8), Color(0xFF42118E), Color(0xFF090711)],
        ).createShader(Offset.zero & size),
    );

    final front = Path()
      ..moveTo(0, h * .68 + shift)
      ..cubicTo(w * .25, h * .35, w * .42, h * .96,
          w * .68, h * .61 + shift)
      ..cubicTo(w * .83, h * .40, w * .93, h * .54, w, h * .35)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      front,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF7628D1), Color(0xFF1A092E), Color(0xFF030308)],
        ).createShader(Offset.zero & size),
    );

    final edge = Path()
      ..moveTo(0, h * .68 + shift)
      ..cubicTo(w * .25, h * .35, w * .42, h * .96,
          w * .68, h * .61 + shift)
      ..cubicTo(w * .83, h * .40, w * .93, h * .54, w, h * .35);

    canvas.drawPath(
      edge,
      Paint()
        ..color = const Color(0xFFE3C5FF).withOpacity(.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _WaveArtworkPainter oldDelegate) =>
      oldDelegate.phase != phase;
}
