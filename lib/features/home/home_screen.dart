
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
  static const Color dark = Color(0xFF07120F);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFAF9FD),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
              child: Column(
                children: [
                  _prayerCard(context),
                  const SizedBox(height: 17),
                  Row(
                    children: [
                      Expanded(
                        child: _feature(
                          context,
                          'Namaz',
                          'Tracker',
                          Icons.mosque_rounded,
                          () => _open(context, const PrayerScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          context,
                          'Tasbeeh',
                          '',
                          Icons.circle_outlined,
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
                          context,
                          'Azkar',
                          '',
                          Icons.menu_book_rounded,
                          () => _open(context, const AzkarScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _feature(
                          context,
                          'Islamic',
                          'Calendar',
                          Icons.calendar_month_rounded,
                          () => _open(context, const CalendarScreen()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _progressHeading(),
                  const SizedBox(height: 8),
                  _progressCard(),
                ],
              ),
            ),
            SizedBox(
              height: 125,
              width: double.infinity,
              child: const HomeBottomWaves(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return SizedBox(
      height: 290,
      child: Stack(
        children: [
          const Positioned.fill(
            child: HomeNightArtwork(),
          ),
          Positioned(
            top: 8,
            left: 15,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.menu_rounded,
                color: Colors.white,
                size: 27,
              ),
            ),
          ),
          Positioned(
            top: 8,
            right: 15,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 27,
              ),
            ),
          ),
          const Positioned(
            top: 64,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'SUKOON',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    shadows: [
                      Shadow(
                        color: Color(0xFF9B6CFF),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Peace • Faith • Wellness',
                  style: TextStyle(
                    color: Color(0xFFE7DDF8),
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Container(
              height: 76,
              padding: const EdgeInsets.symmetric(horizontal: 13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(23),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.22),
                    blurRadius: 17,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFE9E3F1),
                    child: Icon(
                      Icons.person,
                      size: 32,
                      color: Color(0xFF4A355E),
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
                            color: Color(0xFF17131E),
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Welcome to SUKOON',
                          style: TextStyle(
                            color: Color(0xFF6D6577),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF31243E),
                    size: 28,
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
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF913FF2),
            Color(0xFF6319C5),
            Color(0xFF321078),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withOpacity(.25),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            Positioned(
              right: -12,
              bottom: -18,
              child: Icon(
                Icons.mosque_rounded,
                size: 150,
                color: Colors.white.withOpacity(.18),
              ),
            ),
            Positioned(
              right: 35,
              bottom: 7,
              child: Icon(
                Icons.mosque_rounded,
                size: 86,
                color: lime.withOpacity(.8),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(19),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's Prayer",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Fajr',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    '05:12 AM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _open(context, const PrayerScreen()),
                    child: const Text(
                      'View Details  →',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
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
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 105,
        decoration: BoxDecoration(
          color: dark,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFF244A38),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.12),
              blurRadius: 9,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: lime,
              size: 34,
              shadows: [
                Shadow(
                  color: lime.withOpacity(.4),
                  blurRadius: 12,
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (subtitle.isNotEmpty)
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _progressHeading() {
    return const Row(
      children: [
        Text(
          'Your Progress',
          style: TextStyle(
            color: Color(0xFF17131E),
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        Spacer(),
        Text(
          'View All  →',
          style: TextStyle(
            color: purple,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _progressCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            height: 70,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 66,
                  height: 66,
                  child: CircularProgressIndicator(
                    value: .75,
                    strokeWidth: 7,
                    backgroundColor: const Color(0xFFECE7F1),
                    valueColor: const AlwaysStoppedAnimation<Color>(purple),
                  ),
                ),
                const Text(
                  '75%',
                  style: TextStyle(
                    color: Color(0xFF21182A),
                    fontSize: 16,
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
                    color: Color(0xFF21182A),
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
            color: Color(0xFF7DAD42),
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
