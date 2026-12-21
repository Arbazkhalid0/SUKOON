import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/motif_background.dart';
import 'prayer_data_service.dart';

class PrayerDetailsScreen extends StatefulWidget {
  const PrayerDetailsScreen({super.key});

  @override
  State<PrayerDetailsScreen> createState() =>
      _PrayerDetailsScreenState();
}

class _PrayerDetailsScreenState extends State<PrayerDetailsScreen> {
  PrayerLocation? location;
  PrayerTimes? times;
  PrayerTimes? tomorrow;

  bool loading = true;
  String method = 'karachi';

  @override
  void initState() {
    super.initState();
    _loadTimes();
  }

  Future<void> _loadTimes() async {
    final savedLocation = await PrayerDataService.loadLocation();
    final savedMethod =
        await PrayerDataService.loadCalculationMethod();

    if (!mounted) return;

    if (savedLocation == null) {
      setState(() {
        loading = false;
      });
      return;
    }

    final now = DateTime.now();

    final todayTimes = PrayerDataService.calculate(
      date: now,
      latitude: savedLocation.latitude,
      longitude: savedLocation.longitude,
      method: savedMethod,
    );

    final tomorrowTimes = PrayerDataService.calculate(
      date: now.add(const Duration(days: 1)),
      latitude: savedLocation.latitude,
      longitude: savedLocation.longitude,
      method: savedMethod,
    );

    setState(() {
      location = savedLocation;
      times = todayTimes;
      tomorrow = tomorrowTimes;
      method = savedMethod;
      loading = false;
    });
  }

  String _time(DateTime value) {
    return DateFormat('hh:mm a').format(value);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());

    if (loading) {
      return const Scaffold(
        backgroundColor: AppColors.black,
        body: Center(
          child: CircularProgressIndicator(
            color: AppColors.lime,
          ),
        ),
      );
    }

    if (location == null || times == null || tomorrow == null) {
      return Scaffold(
        backgroundColor: AppColors.black,
        appBar: AppBar(
          title: const Text('Prayer Details'),
          backgroundColor: Colors.transparent,
        ),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Please select your location in Settings first.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      );
    }

    final prayerRows = [
      _PrayerRowData(
        name: 'Fajr',
        icon: Icons.nightlight_round,
        start: times!.fajr,
        end: times!.sunrise,
        endLabel: 'Sunrise',
      ),
      _PrayerRowData(
        name: 'Dhuhr',
        icon: Icons.wb_sunny_outlined,
        start: times!.dhuhr,
        end: times!.asr,
        endLabel: 'Asr begins',
      ),
      _PrayerRowData(
        name: 'Asr',
        icon: Icons.wb_twilight_rounded,
        start: times!.asr,
        end: times!.maghrib,
        endLabel: 'Maghrib begins',
      ),
      _PrayerRowData(
        name: 'Maghrib',
        icon: Icons.nights_stay_rounded,
        start: times!.maghrib,
        end: times!.isha,
        endLabel: 'Isha begins',
      ),
      _PrayerRowData(
        name: 'Isha',
        icon: Icons.dark_mode_rounded,
        start: times!.isha,
        end: tomorrow!.fajr,
        endLabel: 'Next Fajr',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: const Text(
          'Prayer Details',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: MotifBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 25),
          children: [
            GlowCard(
              tint: const Color(0xFF2A164C),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TODAY AT',
                    style: TextStyle(
                      color: AppColors.lime,
                      letterSpacing: 1.5,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    location!.name,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    today,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'DAILY PRAYER TIMETABLE',
              style: TextStyle(
                color: AppColors.lime,
                letterSpacing: 1.5,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            ...prayerRows.map((row) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlowCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.violet.withOpacity(.22),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          row.icon,
                          color: AppColors.lime,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              row.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Ends: ${row.endLabel}',
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _time(row.start),
                            style: const TextStyle(
                              color: AppColors.lime,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Until ${_time(row.end)}',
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
            }),
            const SizedBox(height: 10),
            const Text(
              'Sunrise',
              style: TextStyle(
                color: AppColors.lime,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            GlowCard(
              child: Row(
                children: [
                  const Icon(
                    Icons.wb_sunny_rounded,
                    color: AppColors.lime,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Sunrise time',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Text(
                    _time(times!.sunrise),
                    style: const TextStyle(
                      color: AppColors.lime,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Times are calculated for the selected location. '
              'Please compare them with your local mosque timetable.',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 11,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerRowData {
  final String name;
  final IconData icon;
  final DateTime start;
  final DateTime end;
  final String endLabel;

  const _PrayerRowData({
    required this.name,
    required this.icon,
    required this.start,
    required this.end,
    required this.endLabel,
  });
}
