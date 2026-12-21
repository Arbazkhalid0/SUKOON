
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
                          Icons.mosque_rounded,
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
                          Icons.circle_outlined,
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
                          Icons.menu_book_rounded,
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
                          Icons.calendar_month_rounded,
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
    IconData icon,
    Color tint,
    VoidCallback onTap,
    int order,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(
        milliseconds: 500 + (order * 110),
      ),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, (1 - value) * 16),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(19),
          child: Ink(
            height: 142,
            decoration: BoxDecoration(
              color: const Color(0xFF061A14),
              borderRadius: BorderRadius.circular(19),
              border: Border.all(
                color: const Color(0xFF315B43).withOpacity(.75),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF071B13).withOpacity(.20),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
                BoxShadow(
                  color: tint.withOpacity(.10),
                  blurRadius: 18,
                  spreadRadius: -4,
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -17,
                  top: -22,
                  child: Icon(
                    icon,
                    size: 105,
                    color: Colors.white.withOpacity(.035),
                  ),
                ),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF10291D),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFC6FF34)
                                    .withOpacity(.13),
                                blurRadius: 17,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Icon(
                            icon,
                            color: HomeScreen.lime,
                            size: 34,
                          ),
                        ),

                        const SizedBox(height: 8),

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
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFFB8C7BD),
                            fontSize: 10,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
