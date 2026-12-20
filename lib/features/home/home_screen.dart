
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
  static const Color ink = Color(0xFF0A0712);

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
                  _sectionHeading('Explore SUKOON', 'VIEW ALL  →'),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          title: 'Namaz Tracker',
                          subtitle: 'Stay connected',
                          imagePath: 'assets/images/feature_namaz.png',
                          onTap: () =>
                              _open(context, const PrayerScreen()),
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
                          onTap: () =>
                              _open(context, const TasbeehScreen()),
                          glowColor: const Color(0xFFCE9AFF),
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
                          onTap: () =>
                              _open(context, const AzkarScreen()),
                          glowColor: const Color(0xFFE5C6FF),
                          order: 2,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          title: 'Islamic Calendar',
                          subtitle: 'Important dates',
                          imagePath: 'assets/images/feature_calendar.png',
                          onTap: () =>
                              _open(context, const CalendarScreen()),
                          glowColor: const Color(0xFFFFD98A),
                          order: 3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),
                  _sectionHeading('Your Progress', 'VIEW ALL  →'),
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
                      Shadow(color: Color(0xFFB66BFF), blurRadius: 22),
                      Shadow(color: Color(0xFFFFD98D), blurRadius: 10),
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
                    shadows: [
                      Shadow(color: Colors.black, blurRadius: 8),
                    ],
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
                    color: Colors.black.withOpacity(.30),
                    blurRadius: 22,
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
                    onTap: () =>
                        _open(context, const PrayerScreen()),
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

  Widget _sectionHeading(String title, String action) {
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
        Text(
          action,
          style: const TextStyle(
            color: purple,
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  // 3D NOOR GLASS FEATURE BUTTONS
  Widget _feature({
    required String title,
    required String subtitle,
    required String imagePath,
    required VoidCallback onTap,
    required Color glowColor,
    required int order,
  }) {
    return _NoorGlassCard(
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

// GLASS CARD WITH REFLECTION, GLOW AND SHINE
class _NoorGlassCard extends StatefulWidget {
  const _NoorGlassCard({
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
  State<_NoorGlassCard> createState() => _NoorGlassCardState();
}

class _NoorGlassCardState extends State<_NoorGlassCard>
    with TickerProviderStateMixin {
  late final AnimationController _shineController;
  late final AnimationController _floatController;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();

    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat();

    _floatController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2400 + widget.order * 180),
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
        final float = _floatController.value;
        return Transform.translate(
          offset: Offset(0, -1.5 + (float * 3)),
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? .965 : 1,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          child: Container(
            height: 146,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
              boxShadow: [
                BoxShadow(
                  color: widget.glowColor.withOpacity(.23),
                  blurRadius: 22,
                  spreadRadius: -2,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: const Color(0xFF5A1C91).withOpacity(.18),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(23),
              child: Stack(
                children: [
                  // Glass background and blur
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 13,
                        sigmaY: 13,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFFB987F0).withOpacity(.82),
                              const Color(0xFF7136B3).withOpacity(.84),
                              const Color(0xFF351451).withOpacity(.94),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Soft inner light
                  Positioned(
                    top: -42,
                    left: -25,
                    child: Container(
                      width: 170,
                      height: 115,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.white.withOpacity(.48),
                            const Color(0xFFD8B6FF).withOpacity(.16),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Glass reflection on right
                  Positioned(
                    right: -36,
                    top: 27,
                    child: Container(
                      width: 125,
                      height: 125,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(.18),
                          width: 10,
                        ),
                      ),
                    ),
                  ),

                  // Main card content
                  Padding(
                    padding: const EdgeInsets.fromLTRB(9, 7, 9, 9),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: _GlassFeatureImage(
                              imagePath: widget.imagePath,
                              glowColor: widget.glowColor,
                            ),
                          ),
                        ),
                        Text(
                          widget.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: .1,
                            shadows: [
                              Shadow(
                                color: Color(0x990E061B),
                                blurRadius: 8,
                                offset: Offset(0, 2),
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
                          style: TextStyle(
                            color: Colors.white.withOpacity(.90),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            shadows: const [
                              Shadow(
                                color: Color(0x770E061B),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Moving shine strip
                  Positioned.fill(
                    child: IgnorePointer(
                      child: AnimatedBuilder(
                        animation: _shineController,
                        builder: (context, child) {
                          final position = _shineController.value;
                          return FractionalTranslation(
                            translation: Offset(
                              -1.8 + (position * 3.6),
                              0,
                            ),
                            child: Transform.rotate(
                              angle: -.22,
                              child: Container(
                                width: 48,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.white.withOpacity(.02),
                                      Colors.white.withOpacity(.25),
                                      Colors.white.withOpacity(.04),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Fine glowing glass border
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          border: Border.all(
                            color: Colors.white.withOpacity(.48),
                            width: 1.25,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Small sparkle
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: const Color(0xFFFFFFB8),
                      size: 15,
                      shadows: [
                        Shadow(
                          color: widget.glowColor.withOpacity(.95),
                          blurRadius: 12,
                        ),
                      ],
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

// IMAGE WITH SOFT 3D GLOW
class _GlassFeatureImage extends StatelessWidget {
  const _GlassFeatureImage({
    required this.imagePath,
    required this.glowColor,
  });

  final String imagePath;
  final Color glowColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 128,
      height: 98,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 105,
            height: 82,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: glowColor.withOpacity(.38),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(.15),
                  blurRadius: 15,
                ),
              ],
            ),
          ),

          Image.asset(
            imagePath,
            width: 124,
            height: 96,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.image_not_supported_outlined,
                color: Color(0xFFC6FF34),
                size: 34,
              );
            },
          ),
        ],
      ),
    );
  }
}
