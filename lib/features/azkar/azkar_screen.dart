
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/motif_background.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  int tab = 0;

  final List<String> tabs = ['Morning', 'Evening', 'Daily'];

  final List<List<String>> items = [
    [
      'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ',
      'Asbahna wa asbahal-mulku lillah',
      'We have entered the morning and the dominion belongs to Allah.',
    ],
    [
      'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ',
      'Amsayna wa amsal-mulku lillah',
      'We have entered the evening and the dominion belongs to Allah.',
    ],
    [
      'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      'SubhanAllahi wa bihamdihi',
      'Glory be to Allah and praise is to Him.',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return MotifBackground(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Daily Azkar',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Keep your heart close to remembrance.',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.panel,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: List.generate(
                tabs.length,
                (i) => Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        tab = i;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: tab == i
                            ? AppColors.violet
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        tabs[i],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          ...List.generate(
            4,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: GlowCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Text(
                          'REMEMBRANCE 0${i + 1}',
                          style: const TextStyle(
                            color: AppColors.lime,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.bookmark_border,
                          color: AppColors.muted,
                          size: 19,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      items[tab][0],
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        fontSize: 25,
                        height: 1.8,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      items[tab][1],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.purpleLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      items[tab][2],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: AppColors.line),
                    Row(
                      children: [
                        const Icon(
                          Icons.repeat,
                          color: AppColors.lime,
                          size: 18,
                        ),
                        const SizedBox(width: 7),
                        const Text(
                          'Repeat 3 times',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 11,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.check_circle_outline,
                            color: AppColors.lime,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
