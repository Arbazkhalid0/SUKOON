import 'dart:async';

import 'package:flutter/material.dart';

import 'home_artwork.dart';
import '../prayer/live_prayer_card.dart';
import '../prayer/prayer_data_service.dart';
import '../prayer/prayer_screen.dart';
import '../tasbeeh/tasbeeh_screen.dart';
import '../azkar/azkar_screen.dart';
import '../calendar/calendar_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const Color purple = Color(0xFF7E3BED);
  static const Color lime = Color(0xFFC6FF34);
  static const Color ink = Color(0xFF0A0712);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String profileName = '';

  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _loadProfile();

    _clockTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) {
        if (mounted) setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final name = await PrayerDataService.loadProfileName();

    if (!mounted) return;

    setState(() {
      profileName = name;
    });
  }

  String get _greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  String get _currentTime {
    final now = DateTime.now();

    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  String get _currentDate {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final now = DateTime.now();

    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F4FB),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _header(context),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LivePrayerCard(),

                  const SizedBox(height: 23),

                  _sectionHeading(
                    'Explore SUKOON',
                    'VIEW ALL  →',
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          'Namaz Tracker',
                          'Stay connected',
                          'assets/images/feature_namaz.png',
                          const Color(0xFF6826B9),
                          () => _open(
                            context,
                            const PrayerScreen(),
                          ),
                          0,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: _feature(
                          'Tasbeeh',
                          'Remember Allah',
                          'assets/images/feature_tasbeeh.png',
                          const Color(0xFF37145F),
                          () => _open(
                            context,
                            const TasbeehScreen(),
                          ),
                          1,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          'Azkar',
                          'Daily remembrance',
                          'assets/images/feature_azkar.png',
                          const Color(0xFF54218D),
                          () => _open(
                            context,
                            const AzkarScreen(),
                          ),
                          2,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: _feature(
                          'Islamic Calendar',
                          'Important dates',
                          'assets/images/feature_calendar.png',
                          const Color(0xFF291044),
                          () => _open(
                            context,
                            const CalendarScreen(),
                          ),
                          3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  _sectionHeading(
                    'Your Progress',
                    'VIEW ALL  →',
                  ),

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

  Widget _header(BuildContext context) {
    return SizedBox(
      height: 370,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: HomeNightArtwork(),
          ),

          Positioned(
            top: 8,
            left: 11,
            child: _headerButton(
              Icons.menu_rounded,
              () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),

          Positioned(
            top: 8,
            right: 11,
            child: _headerButton(
              Icons.notifications_none_rounded,
              () {},
            ),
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
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        blurRadius: 8,
                      ),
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
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 850),
              curve: Curves.easeOutBack,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, (1 - value) * 24),
                  child: Opacity(
                    opacity: value.clamp(0.0, 1.0).toDouble(),
                    child: child,
                  ),
                );
              },
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SettingsScreen(),
                    ),
                  ).then((_) => _loadProfile());
                },
                child: Container(
                  height: 82,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                  ),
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
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Color(0xFFEDE3FA),
                        child: Icon(
                          Icons.person_rounded,
                          color: Color(0xFF59318C),
                          size: 31,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Assalam o Alaikum${profileName.isEmpty ? '!' : ', $profileName!'}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF17121F),
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              '$_greeting  •  $_currentTime',
                              style: const TextStyle(
                                color: Color(0xFF777080),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 2),

                            Text(
                              _currentDate,
                              style: const TextStyle(
                                color: Color(0xFF938B9C),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Color(0xFF453650),
                        size: 27,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerButton(
    IconData icon,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 25,
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(
    String title,
    String action,
  ) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            color: HomeScreen.lime,
            borderRadius: BorderRadius.circular(4),
          ),
        ),

        const SizedBox(width: 9),

        Text(
          title,
          style: const TextStyle(
            color: HomeScreen.ink,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
        ),

        const Spacer(),

        Text(
          action,
          style: const TextStyle(
            color: HomeScreen.purple,
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  Widget _feature(
    String title,
    String subtitle,
    String imagePath,
    Color tint,
    VoidCallback onTap,
    int order,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 550 + (order * 110)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Transform.translate(
        offset: Offset(0, (1 - value) * 13),
        child: Opacity(opacity: value, child: child),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Ink(
            height: 140,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF0E5FF),
                  Color(0xFFD7B9FF),
                  Color(0xFF8D4BD0),
                  Color(0xFF54218D),
                ],
                stops: [0.0, .30, .68, 1.0],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: const Color(0xFFFFF5FF).withOpacity(.88),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: tint.withOpacity(.22),
                  blurRadius: 20,
                  spreadRadius: -2,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: const Color(0xFF6D35A5).withOpacity(.10),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(21),
              child: Stack(
                children: [
                  Positioned(
                    top: -34,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 150,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withOpacity(.72),
                              const Color(0xFFEBD9FF).withOpacity(.36),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -35,
                    top: 38,
                    child: Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(.16),
                          width: 9,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(9, 7, 9, 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: _ShiningFeatureImage(
                              imagePath: imagePath,
                              tint: tint,
                            ),
                          ),
                        ),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                            letterSpacing: .1,
                            shadows: [
                              Shadow(
                                color: Color(0x77320C58),
                                blurRadius: 7,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.88),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                            shadows: const [
                              Shadow(
                                color: Color(0x66320C58),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      size: 13,
                      color: const Color(0xFFFFFFA8).withOpacity(.98),
                      shadows: [
                        Shadow(
                          color: const Color(0xFFFFF1A8).withOpacity(.8),
                          blurRadius: 10,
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

  Widget _progressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 16,
      ),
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
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      HomeScreen.purple,
                    ),
                  ),
                ),

                const Text(
                  '75%',
                  style: TextStyle(
                    color: HomeScreen.ink,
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
                    color: HomeScreen.ink,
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
      MaterialPageRoute(
        builder: (_) => page,
      ),
    );
  }
}


/// Displays the original feature artwork with a soft halo and a moving shine.
class _ShiningFeatureImage extends StatefulWidget {
  const _ShiningFeatureImage({
    required this.imagePath,
    required this.tint,
  });

  final String imagePath;
  final Color tint;

  @override
  State<_ShiningFeatureImage> createState() => _ShiningFeatureImageState();
}

class _ShiningFeatureImageState extends State<_ShiningFeatureImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      height: 91,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 94,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.tint.withOpacity(.26),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(.24),
                  blurRadius: 18,
                  spreadRadius: -2,
                ),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final shift = -1.7 + (_controller.value * 3.4);
              return ShaderMask(
                blendMode: BlendMode.srcATop,
                shaderCallback: (bounds) {
                  return LinearGradient(
                    begin: Alignment(shift, -1),
                    end: Alignment(shift + .75, 1),
                    colors: [
                      Colors.white.withOpacity(0),
                      Colors.white.withOpacity(.08),
                      Colors.white.withOpacity(.72),
                      Colors.white.withOpacity(.08),
                      Colors.white.withOpacity(0),
                    ],
                    stops: const [0, .36, .50, .64, 1],
                  ).createShader(bounds);
                },
                child: child,
              );
            },
            child: Image.asset(
              widget.imagePath,
              width: 108,
              height: 88,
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
          ),
        ],
      ),
    );
  }
}
