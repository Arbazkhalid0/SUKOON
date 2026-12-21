import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'prayer_data_service.dart';
import 'prayer_details_screen.dart';
import '../settings/settings_screen.dart';

class LivePrayerCard extends StatefulWidget {
  const LivePrayerCard({super.key});

  @override
  State<LivePrayerCard> createState() => _LivePrayerCardState();
}

class _LivePrayerCardState extends State<LivePrayerCard> {
  PrayerLocation? location;
  PrayerCardInfo? prayerInfo;

  String method = 'karachi';
  bool loading = true;

  Timer? timer;
  DateTime? loadedDate;

  @override
  void initState() {
    super.initState();
    _loadPrayerData();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        final now = DateTime.now();

        if (loadedDate == null ||
            loadedDate!.year != now.year ||
            loadedDate!.month != now.month ||
            loadedDate!.day != now.day) {
          _loadPrayerData();
        } else if (mounted) {
          setState(() {});
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future<void> _loadPrayerData() async {
    final savedLocation = await PrayerDataService.loadLocation();
    final savedMethod =
        await PrayerDataService.loadCalculationMethod();

    if (!mounted) return;

    if (savedLocation == null) {
      setState(() {
        location = null;
        prayerInfo = null;
        method = savedMethod;
        loading = false;
      });
      return;
    }

    final now = DateTime.now();

    final info = PrayerDataService.currentOrNext(
      now: now,
      location: savedLocation,
      method: savedMethod,
    );

    setState(() {
      location = savedLocation;
      prayerInfo = info;
      method = savedMethod;
      loading = false;
      loadedDate = now;
    });
  }

  String _formatCountdown(Duration duration) {
    if (duration.isNegative) {
      duration = Duration.zero;
    }

    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';
  }

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SettingsScreen(),
      ),
    ).then((_) => _loadPrayerData());
  }

  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PrayerDetailsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final info = prayerInfo;

    final remaining = info == null
        ? Duration.zero
        : info.countdownTarget.difference(now);

    final prayerTime = info == null
        ? '--:--'
        : DateFormat('hh:mm a').format(info.start);

    final countdown = _formatCountdown(remaining);

    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF963FF0),
            Color(0xFF6B22C5),
            Color(0xFF35105F),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7E3BED).withOpacity(.27),
            blurRadius: 17,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            Positioned(
              right: -3,
              top: 0,
              bottom: 0,
              width: 190,
              child: Opacity(
                opacity: .82,
                child: Image.asset(
                  'assets/images/mosque_night.jpg',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                  errorBuilder: (_, __, ___) {
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF7125C8).withOpacity(.98),
                      const Color(0xFF7125C8).withOpacity(.86),
                      Colors.transparent,
                    ],
                    stops: const [0, .53, 1],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(19, 13, 14, 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        "TODAY'S PRAYER",
                        style: TextStyle(
                          color: Color(0xFFEAD9FF),
                          fontSize: 10,
                          letterSpacing: 1.3,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 7),
                      if (location != null)
                        Expanded(
                          child: Text(
                            '(${location!.name})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFE8D7FF),
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),

                  if (loading)
                    const Text(
                      'Loading...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    )
                  else if (info == null)
                    const Text(
                      'Set Location',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    )
                  else
                    Text(
                      info.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                  if (info != null) ...[
                    Text(
                      prayerTime,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          info.isActive
                              ? Icons.hourglass_bottom_rounded
                              : Icons.hourglass_top_rounded,
                          size: 13,
                          color: const Color(0xFFC6FF34),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          info.isActive ? 'ENDS IN' : 'STARTS IN',
                          style: const TextStyle(
                            color: Color(0xFFC6FF34),
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: .8,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          countdown,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            fontFeatures: [
                              FontFeature.tabularFigures(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ] else if (!loading) ...[
                    const Text(
                      'Choose your city in Settings',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],

                  const Spacer(),

                  GestureDetector(
                    onTap: info == null ? _openSettings : _openDetails,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          info == null
                              ? 'SET LOCATION'
                              : 'VIEW PRAYER DETAILS',
                          style: const TextStyle(
                            color: Color(0xFFC6FF34),
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: .7,
                          ),
                        ),
                        const SizedBox(width: 7),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0xFFC6FF34),
                          size: 15,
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
}
