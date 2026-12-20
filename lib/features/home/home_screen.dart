
import 'dart:ui';
import 'package:flutter/material.dart';

import 'home_artwork.dart';
import '../prayer/prayer_screen.dart';
import '../tasbeeh/tasbeeh_screen.dart';
import '../azkar/azkar_screen.dart';
import '../calendar/calendar_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color purple = Color(0xFF7E3BED);
  static const Color lime = Color(0xFFC6FF34);
  static const Color ink = Color(0xFF17121F);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F4FB),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _header(),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _prayerCard(context),
                  const SizedBox(height: 23),
                  _sectionHeading('Explore SUKOON'),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          title: 'Namaz Tracker',
                          subtitle: 'Stay connected',
                          imagePath: 'assets/images/feature_namaz.png',
                          onTap: () => _open(context, const PrayerScreen()),
                          glowColor: const Color(0xFFC6FF34),
                          order: 0,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          title: 'Tasbeeh',
                          subtitle: 'Remember Allah',
                          imagePath: 'assets/images/feature_tasbeeh.png',
                          onTap: () => _open(context, const TasbeehScreen()),
                          glowColor: const Color(0xFFB68AFF),
                          order: 1,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          title: 'Azkar',
                          subtitle: 'Daily remembrance',
                          imagePath: 'assets/images/feature_azkar.png',
                          onTap: () => _open(context, const AzkarScreen()),
                          glowColor: const Color(0xFFE0B9FF),
                          order: 2,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          title: 'Islamic Calendar',
                          subtitle: 'Important dates',
                          imagePath: 'assets/images/feature_calendar.png',
                          onTap: () => _open(context, const CalendarScreen()),
                          glowColor: const Color(0xFFFFD98A),
                          order: 3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),
                  _sectionHeading('Your Progress'),
                  const SizedBox(height: 12),
                  _progressCard(),
                ],
              ),
            ),

            const SizedBox(
              height: 112,
              width: double.infinity,
              child: HomeBottomWaves(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return SizedBox(
      height: 344,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(child: HomeNightArtwork()),

          Positioned(
            top: 8,
            left: 11,
            child: _headerButton(Icons.menu_rounded),
          ),

          Positioned(
            top: 8,
            right: 11,
            child: _headerButton(Icons.notifications_none_rounded),
          ),

          const Positioned(
            top: 158,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'SUKOON',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 3.2,
                    shadows: [
                      Shadow(
                        color: Color(0xFFB66BFF),
                        blurRadius: 22,
                      ),
                      Shadow(
                        color: Color(0xFFFFD98D),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Peace  •  Faith  •  Wellness',
                  style: TextStyle(
                    color: Color(0xFFE9DDFB),
                    fontSize: 12,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 18,
            right: 18,
            bottom: 0,
            child: Container(
              height: 78,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFFDFBFF),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.25),
                    blurRadius: 20,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFEDE3FA),
                    child: Icon(
                      Icons.person_rounded,
                      color: Color(0xFF59318C),
                      size: 31,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Assalam o Alaikum!',
                          style: TextStyle(
                            color: Color(0xFF17121F),
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Welcome to SUKOON',
                          style: TextStyle(
                            color: Color(0xFF777080),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF453650),
                    size: 27,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerButton(IconData icon) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 25),
    );
  }

  Widget _prayerCard(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF963FF0),
            Color(0xFF6B22C5),
            Color(0xFF35105F),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withOpacity(.27),
            blurRadius: 17,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            Positioned(
              right: -3,
              top: 0,
              bottom: 0,
              width: 190,
              child: Opacity(
                opacity: .82,
                child: Image.asset(
                  'assets/images/mosque_night.jpg',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF7125C8).withOpacity(.98),
                      const Color(0xFF7125C8).withOpacity(.80),
                      Colors.transparent,
                    ],
                    stops: const [0, .48, 1],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(19, 15, 16, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TODAY'S PRAYER",
                    style: TextStyle(
                      color: Color(0xFFEAD9FF),
                      fontSize: 11,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Fajr',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    '05:12 AM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _open(context, const PrayerScreen()),
                    child: const Text(
                      'VIEW PRAYER DETAILS  →',
                      style: TextStyle(
                        color: lime,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .7,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeading(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            color: lime,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 9),
        Text(
          title,
          style: const TextStyle(
            color: ink,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
        ),
        const Spacer(),
        const Text(
          'VIEW ALL  →',
          style: TextStyle(
            color: purple,
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  Widget _feature({
    required String title,
    required String subtitle,
    required String imagePath,
    required VoidCallback onTap,
    required Color glowColor,
    required int order,
  }) {
    return _TransparentGlassCard(
      title: title,
      subtitle: subtitle,
      imagePath: imagePath,
      onTap: onTap,
      glowColor: glowColor,
      order: order,
    );
  }

  Widget _progressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF28133F).withOpacity(.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 76,
            height: 76,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 72,
                  height: 72,
                  child: CircularProgressIndicator(
                    value: .75,
                    strokeWidth: 7,
                    backgroundColor: const Color(0xFFECE6F3),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(purple),
                  ),
                ),
                const Text(
                  '75%',
                  style: TextStyle(
                    color: ink,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Goals',
                  style: TextStyle(
                    color: ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Keep your spiritual journey going!',
                  style: TextStyle(
                    color: Color(0xFF81798A),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.spa_rounded,
            color: Color(0xFF8BB64A),
            size: 38,
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

// --------------------------------------------------
// TRANSPARENT GLASS FEATURE CARD
// --------------------------------------------------

class _TransparentGlassCard extends StatefulWidget {
  const _TransparentGlassCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
    required this.glowColor,
    required this.order,
  });

  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;
  final Color glowColor;
  final int order;

  @override
  State<_TransparentGlassCard> createState() =>
      _TransparentGlassCardState();
}

class _TransparentGlassCardState extends State<_TransparentGlassCard>
    with TickerProviderStateMixin {
  late final AnimationController _shineController;
  late final AnimationController _floatController;

  bool _pressed = false;

  @override
  void initState() {
    super.initState();

    _shineController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2600 + widget.order * 230),
    )..repeat();

    _floatController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3000 + widget.order * 250),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _shineController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -.8 + _floatController.value * 1.6),
          child: child,
        );
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? .965 : 1,
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          child: Container(
            height: 146,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF76529A).withOpacity(.12),
                  blurRadius: 19,
                  spreadRadius: 1,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: const Color(0xFFB58AFF).withOpacity(.08),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 13,
                        sigmaY: 13,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withOpacity(.48),
                              const Color(0xFFE8D9FF).withOpacity(.19),
                              const Color(0xFFF4DDF2).withOpacity(.13),
                              Colors.white.withOpacity(.38),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    left: 18,
                    right: 18,
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.white.withOpacity(.95),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: -46,
                    right: -38,
                    child: Container(
                      width: 145,
                      height: 145,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFB58AFF).withOpacity(.12),
                          width: 13,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 7, 8, 8),
                    child: Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: _IconShine(
                              imagePath: widget.imagePath,
                              glowColor: widget.glowColor,
                              controller: _shineController,
                              order: widget.order,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF251B31),
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                            shadows: [
                              Shadow(
                                color: Colors.white,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF655B70),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withOpacity(.92),
                            width: 1.25,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFF9E78C9).withOpacity(.20),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// ICON IMAGE: INDIVIDUAL GLOW + MOVING SHINE
// --------------------------------------------------

class _IconShine extends StatelessWidget {
  const _IconShine({
    required this.imagePath,
    required this.glowColor,
    required this.controller,
    required this.order,
  });

  final String imagePath;
  final Color glowColor;
  final AnimationController controller;
  final int order;

  @override
  Widget build(BuildContext context) {
    final double imageWidth = order == 1
        ? 82
        : order == 3
            ? 82
            : 90;

    return SizedBox(
      width: 98,
      height: 70,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final pulse = .35 + (controller.value * .25);
          final sweep = (controller.value + order * .19) % 1.0;

          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 76,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      glowColor.withOpacity(.16 + pulse * .22),
                      glowColor.withOpacity(.07),
                      Colors.transparent,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: glowColor.withOpacity(.17 + pulse * .13),
                      blurRadius: 17,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),

              ClipRect(
                child: Image.asset(
                  imagePath,
                  width: imageWidth,
                  height: 66,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported_outlined,
                      color: Color(0xFF7E3BED),
                      size: 30,
                    );
                  },
                ),
              ),

              Positioned.fill(
                child: IgnorePointer(
                  child: ClipRect(
                    child: Align(
                      alignment: Alignment(-1.35 + sweep * 2.7, 0),
                      child: Transform.rotate(
                        angle: -.30,
                        child: Container(
                          width: 13,
                          height: 61,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.white.withOpacity(.05),
                                Colors.white.withOpacity(.78),
                                Colors.white.withOpacity(.08),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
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
