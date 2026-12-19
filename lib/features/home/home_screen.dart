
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
  static const Color ink = Color(0xFF080711);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F6FC),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _prayerCard(context),
                  const SizedBox(height: 20),
                  const Text(
                    'Explore SUKOON',
                    style: TextStyle(
                      color: ink,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          'Namaz Tracker',
                          'Stay connected',
                          Icons.mosque_rounded,
                          const Color(0xFF8A45E5),
                          () => _open(context, const PrayerScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          'Tasbeeh',
                          'Remember Allah',
                          Icons.radio_button_checked_rounded,
                          const Color(0xFF4B218B),
                          () => _open(context, const TasbeehScreen()),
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
                          Icons.auto_stories_rounded,
                          const Color(0xFF6532B2),
                          () => _open(context, const AzkarScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          'Islamic Calendar',
                          'Important dates',
                          Icons.calendar_month_rounded,
                          const Color(0xFF32165D),
                          () => _open(context, const CalendarScreen()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      const Text(
                        'Your Progress',
                        style: TextStyle(
                          color: ink,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'VIEW ALL  →',
                        style: TextStyle(
                          color: purple,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _progressCard(),
                ],
              ),
            ),
            const SizedBox(
              height: 115,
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
      height: 305,
      child: Stack(
        children: [
          const Positioned.fill(
            child: HomeNightArtwork(),
          ),
          Positioned(
            top: 8,
            left: 12,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.menu_rounded,
                color: Colors.white,
                size: 25,
              ),
            ),
          ),
          Positioned(
            top: 8,
            right: 12,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
          const Positioned(
            top: 65,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'SUKOON',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    shadows: [
                      Shadow(
                        color: Color(0xFF9B65FF),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Peace  •  Faith  •  Wellness',
                  style: TextStyle(
                    color: Color(0xFFE4D8FA),
                    fontSize: 12,
                    letterSpacing: 1.1,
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
                color: Colors.white,
                borderRadius: BorderRadius.circular(23),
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
                    backgroundColor: Color(0xFFEDE5F8),
                    child: Icon(
                      Icons.person_rounded,
                      color: Color(0xFF58318B),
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
                            color: Color(0xFF191322),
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
                    Icons.arrow_forward_ios_rounded,
                    color: Color(0xFF4A3B5D),
                    size: 17,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _prayerCard(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 155,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF9B55F3),
            Color(0xFF7129CF),
            Color(0xFF3C147B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withOpacity(.28),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -32,
              child: Icon(
                Icons.mosque_rounded,
                size: 190,
                color: Colors.white.withOpacity(.12),
              ),
            ),
            Positioned(
              right: 30,
              bottom: -10,
              child: Icon(
                Icons.mosque_rounded,
                size: 120,
                color: lime.withOpacity(.22),
              ),
            ),
            Positioned(
              top: -35,
              right: 95,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.07),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 18, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TODAY'S PRAYER",
                    style: TextStyle(
                      color: Color(0xFFE8D8FF),
                      fontSize: 11,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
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

  Widget _feature(
    String title,
    String subtitle,
    IconData icon,
    Color tint,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          height: 125,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                tint,
                const Color(0xFF100B1C),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(.13),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: tint.withOpacity(.20),
                blurRadius: 13,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -18,
                top: -22,
                child: Icon(
                  icon,
                  size: 100,
                  color: Colors.white.withOpacity(.07),
                ),
              ),
              Positioned(
                right: 12,
                bottom: 10,
                child: Icon(
                  Icons.auto_awesome,
                  size: 15,
                  color: lime.withOpacity(.65),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.13),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.white.withOpacity(.17),
                        ),
                      ),
                      child: Icon(
                        icon,
                        color: lime,
                        size: 27,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFD6CBE6),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _progressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF28133F).withOpacity(.07),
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
                    valueColor: const AlwaysStoppedAnimation<Color>(purple),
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
