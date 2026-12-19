
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/motif_background.dart';
import '../../core/widgets/section_title.dart';
import '../tasbeeh/tasbeeh_screen.dart';
import '../calendar/calendar_screen.dart';
import '../reflection/reflection_screen.dart';
import '../azkar/azkar_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MotifBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [AppColors.violet, AppColors.ink],
                    ),
                  ),
                  child: const Icon(
                    Icons.nightlight_round,
                    color: AppColors.lime,
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'S U K O O N',
                      style: TextStyle(
                        letterSpacing: 3,
                        fontWeight: FontWeight.w900,
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      'A moment of peace',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none_rounded),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const Text(
              'Assalamu Alaikum,',
              style: TextStyle(color: AppColors.muted, fontSize: 14),
            ),
            const Text(
              'Find your inner peace.',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 18),
            GlowCard(
              tint: const Color(0xFF28154A),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.nightlight_round, color: AppColors.lime),
                      const SizedBox(width: 8),
                      const Text(
                        'TODAY • 18 DECEMBER 2026',
                        style: TextStyle(
                          letterSpacing: 1,
                          fontSize: 10,
                          color: AppColors.purpleLight,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.more_horiz),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Next Prayer',
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Maghrib',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Spacer(),
                      Text(
                        '06:12',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: AppColors.lime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: .68,
                      minHeight: 6,
                      backgroundColor: AppColors.white.withOpacity(.12),
                      color: AppColors.lime,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your day is moving with purpose',
                    style: TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionTitle('Your daily journey', action: 'VIEW ALL'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _stat('2 / 5', 'Prayers', Icons.mosque)),
                const SizedBox(width: 10),
                Expanded(
                  child: _stat('68%', 'Daily goal', Icons.auto_awesome),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SectionTitle('Explore SUKOON'),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.48,
              children: [
                _tile(
                  context, 'Tasbeeh', 'Count your dhikr',
                  Icons.circle_outlined, AppColors.lime,
                  const TasbeehScreen(),
                ),
                _tile(
                  context, 'Azkar', 'Words of remembrance',
                  Icons.menu_book_rounded, AppColors.purpleLight,
                  const AzkarScreen(),
                ),
                _tile(
                  context, 'Calendar', 'Hijri moments',
                  Icons.calendar_month, AppColors.lime,
                  const CalendarScreen(),
                ),
                _tile(
                  context, 'Reflection', 'Pause & reflect',
                  Icons.spa, AppColors.purpleLight,
                  const ReflectionScreen(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            GlowCard(
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'A gentle reminder',
                          style: TextStyle(
                            color: AppColors.lime,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          '“Verily, in the remembrance of Allah do hearts find rest.”',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Qur’an 13:28',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.auto_awesome,
                    color: AppColors.lime,
                    size: 34,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label, IconData icon) {
    return GlowCard(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Icon(icon, color: AppColors.lime, size: 25),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    String title,
    String sub,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: GlowCard(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 27),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
