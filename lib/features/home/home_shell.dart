
import 'package:flutter/material.dart';

import 'home_screen.dart';
import '../prayer/prayer_screen.dart';
import '../azkar/azkar_screen.dart';
import '../settings/settings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    PrayerScreen(),
    AzkarScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080710),
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: index,
          children: pages,
        ),
      ),
      bottomNavigationBar: Container(
        height: 76,
        padding: const EdgeInsets.fromLTRB(8, 5, 8, 8),
        decoration: const BoxDecoration(
          color: Color(0xFF080710),
          border: Border(
            top: BorderSide(
              color: Color(0xFF30263D),
              width: 0.6,
            ),
          ),
        ),
        child: Row(
          children: [
            _navItem(
              icon: Icons.home_rounded,
              label: 'Home',
              position: 0,
            ),
            _navItem(
              icon: Icons.mosque_rounded,
              label: 'Prayer',
              position: 1,
            ),
            _navItem(
              icon: Icons.front_hand_rounded,
              label: 'Dua',
              position: 2,
            ),
            _navItem(
              icon: Icons.grid_view_rounded,
              label: 'More',
              position: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int position,
  }) {
    final bool selected = index == position;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            index = position;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFF7119E8)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: const Color(0xFF7E3BED)
                          .withOpacity(0.38),
                      blurRadius: 13,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 23,
                color: selected
                    ? Colors.white
                    : const Color(0xFFE7E3EC),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : const Color(0xFFE7E3EC),
                  fontSize: 10,
                  fontWeight: selected
                      ? FontWeight.w800
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
