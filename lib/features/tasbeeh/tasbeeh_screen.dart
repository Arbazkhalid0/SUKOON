
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/motif_background.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int count = 0;
  int target = 33;
  String zikr = 'SubhanAllah';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: const Text(
          'Digital Tasbeeh',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: MotifBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'YOUR MOMENT OF DHIKR',
                    style: TextStyle(
                      color: AppColors.purpleLight,
                      letterSpacing: 2,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 24),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        count++;
                      });
                    },
                    child: Container(
                      width: 260,
                      height: 260,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const SweepGradient(
                          colors: [
                            AppColors.lime,
                            AppColors.violet,
                            AppColors.purpleLight,
                            AppColors.lime,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.violet.withOpacity(.3),
                            blurRadius: 40,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(9),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.ink,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$count',
                              style: const TextStyle(
                                fontSize: 68,
                                fontWeight: FontWeight.w900,
                                color: AppColors.white,
                              ),
                            ),
                            Text(
                              'OF $target',
                              style: const TextStyle(
                                color: AppColors.lime,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    zikr,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 7),

                  const Text(
                    'Tap the circle to count your remembrance',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _chip('33', 33),
                      const SizedBox(width: 9),
                      _chip('99', 99),
                      const SizedBox(width: 9),
                      _chip('100', 100),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              count = 0;
                            });
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.violet,
                          ),
                          onPressed: () {
                            setState(() {
                              count++;
                            });
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Count'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, int number) {
    return ChoiceChip(
      label: Text(label),
      selected: target == number,
      onSelected: (_) {
        setState(() {
          target = number;
          count = 0;
        });
      },
      selectedColor: AppColors.violet,
      backgroundColor: AppColors.panel,
      labelStyle: const TextStyle(color: AppColors.white),
    );
  }
}
