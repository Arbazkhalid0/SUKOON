
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../prayer/prayer_screen.dart';
import '../tasbeeh/tasbeeh_screen.dart';
import '../azkar/azkar_screen.dart';
import '../calendar/calendar_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color _deepGreen = Color(0xFF071B16);
  static const Color _purple = Color(0xFF7419E8);
  static const Color _lime = Color(0xFFC6FF34);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFAF9FD),
      child: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPrayerCard(context),
                  const SizedBox(height: 17),

                  Row(
                    children: [
                      Expanded(
                        child: _featureTile(
                          context,
                          title: 'Namaz',
                          subtitle: 'Tracker',
                          icon: Icons.front_hand_rounded,
                          onTap: () => _open(context, const PrayerScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _featureTile(
                          context,
                          title: 'Tasbeeh',
                          subtitle: '',
                          icon: Icons.circle_outlined,
                          onTap: () => _open(context, const TasbeehScreen()),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _featureTile(
                          context,
                          title: 'Azkar',
                          subtitle: '',
                          icon: Icons.menu_book_rounded,
                          onTap: () => _open(context, const AzkarScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _featureTile(
                          context,
                          title: 'Islamic',
                          subtitle: 'Calendar',
                          icon: Icons.calendar_month_rounded,
                          onTap: () => _open(context, const CalendarScreen()),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Text(
                        'Your Progress',
                        style: TextStyle(
                          color: Color(0xFF17131E),
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () =>
                            _open(context, const PrayerScreen()),
                        child: const Text(
                          'View All  →',
                          style: TextStyle(
                            color: Color(0xFF17131E),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),
                  _buildProgressCard(),

                  const SizedBox(height: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 285,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 235,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF03030A),
                  Color(0xFF090B19),
                  Color(0xFF17202A),
                ],
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
          ),

          Positioned(
            top: 8,
            left: 18,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.menu_rounded,
                color: Colors.white,
                size: 29,
              ),
            ),
          ),

          Positioned(
            top: 8,
            right: 18,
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
            top: 35,
            left: 0,
            right: 0,
            child: _HeaderArch(),
          ),

          const Positioned(
            top: 69,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Icon(
                  Icons.nightlight_round,
                  color: Color(0xFFFFD889),
                  size: 48,
                ),
                SizedBox(height: 5),
                Text(
                  'SUKOON',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  'Peace • Faith • Wellness',
                  style: TextStyle(
                    color: Color(0xFFE9E5F1),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    letterSpacing: .4,
                  ),
                ),
              ],
            ),
          ),

          const Positioned(
            top: 57,
            left: 12,
            child: _Lantern(color: Color(0xFFD6FF66)),
          ),

          const Positioned(
            top: 62,
            right: 12,
            child: _Lantern(color: Color(0xFFFFD6A0)),
          ),

          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Container(
              height: 78,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.20),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFE6E6E6),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 38,
                      color: Color(0xFF26332F),
                    ),
                  ),
                  const SizedBox(width: 13),
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Assalam o Alaikum!',
                          style: TextStyle(
                            color: Color(0xFF17131E),
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Welcome to SUKOON',
                          style: TextStyle(
                            color: Color(0xFF282331),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF17131E),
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

  Widget _buildPrayerCard(BuildContext context) {
    return Container(
      height: 137,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF8C35F4),
            Color(0xFF5C13C7),
            Color(0xFF260A69),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: _purple.withOpacity(.25),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            Positioned(
              right: -8,
              bottom: -17,
              child: Icon(
                Icons.mosque_rounded,
                size: 145,
                color: Colors.white.withOpacity(.20),
              ),
            ),
            Positioned(
              right: 24,
              bottom: 9,
              child: Icon(
                Icons.mosque_rounded,
                size: 83,
                color: _lime.withOpacity(.85),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 18, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's Prayer",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Fajr',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    '05:12 AM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => _open(context, const PrayerScreen()),
                    child: const Row(
                      children: [
                        Text(
                          'View Details',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white70,
                          size: 14,
                        ),
                      ],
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

  Widget _featureTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(23),
        child: Container(
          height: 99,
          decoration: BoxDecoration(
            color: _deepGreen,
            borderRadius: BorderRadius.circular(23),
            border: Border.all(
              color: Colors.white.withOpacity(.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.13),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: _lime,
                size: 34,
              ),
              const SizedBox(height: 5),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Row(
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
                  strokeWidth: 8,
                  backgroundColor: const Color(0xFFE8E5EC),
                  valueColor: const AlwaysStoppedAnimation<Color>(_lime),
                ),
              ),
              const Text(
                '75%',
                style: TextStyle(
                  color: Color(0xFF17131E),
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daily Goals',
                style: TextStyle(
                  color: Color(0xFF17131E),
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Keep going!',
                style: TextStyle(
                  color: Color(0xFF68616F),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.spa_rounded,
          color: Color(0xFF5A9D36),
          size: 43,
        ),
      ],
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

class _HeaderArch extends StatelessWidget {
  const _HeaderArch();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: CustomPaint(
        painter: _ArchPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _ArchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * .18, size.height * .88)
      ..lineTo(size.width * .18, size.height * .48)
      ..quadraticBezierTo(
        size.width * .18,
        size.height * .25,
        size.width * .38,
        size.height * .12,
      )
      ..lineTo(size.width * .50, size.height * .01)
      ..lineTo(size.width * .62, size.height * .12)
      ..quadraticBezierTo(
        size.width * .82,
        size.height * .25,
        size.width * .82,
        size.height * .48,
      )
      ..lineTo(size.width * .82, size.height * .88);

    final paint = Paint()
      ..color = const Color(0xFFDCC5D8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Lantern extends StatelessWidget {
  final Color color;

  const _Lantern({required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 2,
          height: 14,
          color: color.withOpacity(.8),
        ),
        Icon(
          Icons.lightbulb,
          color: color,
          size: 32,
          shadows: [
            Shadow(
              color: color.withOpacity(.8),
              blurRadius: 18,
            ),
          ],
        ),
      ],
    );
  }
}
