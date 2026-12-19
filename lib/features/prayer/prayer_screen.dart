
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/motif_background.dart';
import '../../core/widgets/section_title.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  final List<String> names = [
    'Fajr',
    'Dhuhr',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  final List<String> times = [
    '05:18 AM',
    '12:14 PM',
    '03:42 PM',
    '06:12 PM',
    '07:35 PM',
  ];

  final List<bool> done = [
    true,
    true,
    false,
    false,
    false,
  ];

  @override
  Widget build(BuildContext context) {
    final int completed = done.where((value) => value).length;

    return MotifBackground(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Prayer Tracker',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Stay connected through every prayer.',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 22),

          GlowCard(
            tint: const Color(0xFF2A164C),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NEXT PRAYER',
                  style: TextStyle(
                    color: AppColors.purpleLight,
                    letterSpacing: 2,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(
                      Icons.nightlight_round,
                      color: AppColors.lime,
                      size: 30,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Maghrib',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '06:12 PM',
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.lime,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'A moment to pause, pray and reconnect.',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          SectionTitle(
            'Today’s prayers',
            action: '$completed OF 5 COMPLETE',
          ),

          const SizedBox(height: 12),

          ...List.generate(
            names.length,
            (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlowCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.violet.withOpacity(.2),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          Icons.mosque,
                          color: done[i]
                              ? AppColors.lime
                              : AppColors.purpleLight,
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              names[i],
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              times[i],
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Checkbox(
                        value: done[i],
                        activeColor: AppColors.violet,
                        checkColor: AppColors.white,
                        onChanged: (value) {
                          setState(() {
                            done[i] = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your consistency',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: completed / 5,
                  color: AppColors.lime,
                  backgroundColor: Colors.white12,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(9),
                ),
                const SizedBox(height: 8),
                Text(
                  '$completed of 5 prayers marked complete',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
