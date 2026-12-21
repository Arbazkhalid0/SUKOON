import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';

class PrayerLocation {
  final String name;
  final double latitude;
  final double longitude;

  const PrayerLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

class PrayerPeriod {
  final String name;
  final DateTime start;
  final DateTime end;

  const PrayerPeriod({
    required this.name,
    required this.start,
    required this.end,
  });
}

class PrayerTimes {
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  const PrayerTimes({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });
}

class PrayerCardInfo {
  final String name;
  final DateTime start;
  final DateTime end;
  final DateTime countdownTarget;
  final bool isActive;

  const PrayerCardInfo({
    required this.name,
    required this.start,
    required this.end,
    required this.countdownTarget,
    required this.isActive,
  });

  String get status {
    return isActive ? 'PRAYER IN PROGRESS' : 'NEXT PRAYER';
  }
}

class PrayerDataService {
  static const String _nameKey = 'sukoon_profile_name';
  static const String _locationNameKey = 'prayer_location_name';
  static const String _latitudeKey = 'prayer_latitude';
  static const String _longitudeKey = 'prayer_longitude';
  static const String _methodKey = 'prayer_calculation_method';

  static const List<PrayerLocation> places = [
    PrayerLocation(
      name: 'Lahore',
      latitude: 31.5204,
      longitude: 74.3587,
    ),
    PrayerLocation(
      name: 'Lahore - Gulberg',
      latitude: 31.5110,
      longitude: 74.3430,
    ),
    PrayerLocation(
      name: 'Lahore - DHA',
      latitude: 31.4697,
      longitude: 74.4100,
    ),
    PrayerLocation(
      name: 'Lahore - Johar Town',
      latitude: 31.4697,
      longitude: 74.2728,
    ),
    PrayerLocation(
      name: 'Lahore - Raiwind',
      latitude: 31.2550,
      longitude: 74.2150,
    ),
    PrayerLocation(
      name: 'Karachi',
      latitude: 24.8607,
      longitude: 67.0011,
    ),
    PrayerLocation(
      name: 'Islamabad',
      latitude: 33.6844,
      longitude: 73.0479,
    ),
    PrayerLocation(
      name: 'Rawalpindi',
      latitude: 33.5651,
      longitude: 73.0169,
    ),
    PrayerLocation(
      name: 'Faisalabad',
      latitude: 31.4504,
      longitude: 73.1350,
    ),
    PrayerLocation(
      name: 'Multan',
      latitude: 30.1575,
      longitude: 71.5249,
    ),
    PrayerLocation(
      name: 'Gujranwala',
      latitude: 32.1877,
      longitude: 74.1945,
    ),
    PrayerLocation(
      name: 'Sialkot',
      latitude: 32.4945,
      longitude: 74.5229,
    ),
    PrayerLocation(
      name: 'Peshawar',
      latitude: 34.0151,
      longitude: 71.5249,
    ),
    PrayerLocation(
      name: 'Quetta',
      latitude: 30.1798,
      longitude: 66.9750,
    ),
    PrayerLocation(
      name: 'Bahawalpur',
      latitude: 29.3956,
      longitude: 71.6836,
    ),
    PrayerLocation(
      name: 'Sargodha',
      latitude: 32.0836,
      longitude: 72.6711,
    ),
    PrayerLocation(
      name: 'Sahiwal',
      latitude: 30.6700,
      longitude: 73.1064,
    ),
    PrayerLocation(
      name: 'Sheikhupura',
      latitude: 31.7131,
      longitude: 73.9783,
    ),
  ];

  static Future<String> loadProfileName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? '';
  }

  static Future<void> saveProfileName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name.trim());
  }

  static Future<PrayerLocation?> loadLocation() async {
    final prefs = await SharedPreferences.getInstance();

    final name = prefs.getString(_locationNameKey);
    final latitude = prefs.getDouble(_latitudeKey);
    final longitude = prefs.getDouble(_longitudeKey);

    if (name == null || latitude == null || longitude == null) {
      return null;
    }

    return PrayerLocation(
      name: name,
      latitude: latitude,
      longitude: longitude,
    );
  }

  static Future<void> saveLocation(PrayerLocation location) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_locationNameKey, location.name);
    await prefs.setDouble(_latitudeKey, location.latitude);
    await prefs.setDouble(_longitudeKey, location.longitude);
  }

  static Future<String> loadCalculationMethod() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_methodKey) ?? 'karachi';
  }

  static Future<void> saveCalculationMethod(String method) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_methodKey, method);
  }

  static PrayerLocation nearestPlace(double latitude, double longitude) {
    PrayerLocation nearest = places.first;
    double shortestDistance = double.infinity;

    for (final place in places) {
      final distance = _distanceKm(
        latitude,
        longitude,
        place.latitude,
        place.longitude,
      );

      if (distance < shortestDistance) {
        shortestDistance = distance;
        nearest = place;
      }
    }

    if (shortestDistance <= 35) {
      return PrayerLocation(
        name: 'GPS · ${nearest.name}',
        latitude: latitude,
        longitude: longitude,
      );
    }

    return PrayerLocation(
      name: 'GPS location',
      latitude: latitude,
      longitude: longitude,
    );
  }

  static double _distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371.0;

    final dLat = _radians(lat2 - lat1);
    final dLon = _radians(lon2 - lon1);

    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_radians(lat1)) *
            math.cos(_radians(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);

    return earthRadius *
        2 *
        math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  static PrayerTimes calculate({
    required DateTime date,
    required double latitude,
    required double longitude,
    String method = 'karachi',
  }) {
    double fajrAngle;
    double ishaAngle;

    switch (method) {
      case 'isna':
        fajrAngle = 15;
        ishaAngle = 15;
        break;
      case 'mwl':
        fajrAngle = 18;
        ishaAngle = 17;
        break;
      case 'karachi':
      default:
        fajrAngle = 18;
        ishaAngle = 18;
    }

    final day = DateTime(date.year, date.month, date.day);
    final dayNumber = day.difference(DateTime(date.year, 1, 1)).inDays + 1;

    final gamma = 2 * math.pi / 365 * (dayNumber - 1);

    final equationOfTime = 229.18 *
        (0.000075 +
            0.001868 * math.cos(gamma) -
            0.032077 * math.sin(gamma) -
            0.014615 * math.cos(2 * gamma) -
            0.040849 * math.sin(2 * gamma));

    final declination = 0.006918 -
        0.399912 * math.cos(gamma) +
        0.070257 * math.sin(gamma) -
        0.006758 * math.cos(2 * gamma) +
        0.000907 * math.sin(2 * gamma) -
        0.002697 * math.cos(3 * gamma) +
        0.001480 * math.sin(3 * gamma);

    final latitudeRadians = _radians(latitude);

    final localNoon = DateTime(
      date.year,
      date.month,
      date.day,
      12,
    );

    final timezoneMinutes = localNoon.timeZoneOffset.inMinutes;

    final solarNoon = 720 -
        (4 * longitude) -
        equationOfTime +
        timezoneMinutes;

    final fajrAngleHour = _hourAngle(
      -fajrAngle,
      latitudeRadians,
      declination,
    );

    final sunriseHour = _hourAngle(
      -0.833,
      latitudeRadians,
      declination,
    );

    final asrAltitude = math.atan(
      1 /
          (2 +
              math.tan(
                (latitudeRadians - declination).abs(),
              )),
    );

    final asrHour = _hourAngle(
      asrAltitude * 180 / math.pi,
      latitudeRadians,
      declination,
    );

    final sunsetHour = _hourAngle(
      -0.833,
      latitudeRadians,
      declination,
    );

    final ishaHour = _hourAngle(
      -ishaAngle,
      latitudeRadians,
      declination,
    );

    final fajr = _timeFromMinutes(
      date,
      solarNoon - fajrAngleHour * 4,
    );

    final sunrise = _timeFromMinutes(
      date,
      solarNoon - sunriseHour * 4,
    );

    final dhuhr = _timeFromMinutes(
      date,
      solarNoon + 2,
    );

    final asr = _timeFromMinutes(
      date,
      solarNoon + asrHour * 4,
    );

    final maghrib = _timeFromMinutes(
      date,
      solarNoon + sunsetHour * 4,
    );

    final isha = _timeFromMinutes(
      date,
      solarNoon + ishaHour * 4,
    );

    return PrayerTimes(
      fajr: fajr,
      sunrise: sunrise,
      dhuhr: dhuhr,
      asr: asr,
      maghrib: maghrib,
      isha: isha,
    );
  }

  static PrayerCardInfo currentOrNext({
    required DateTime now,
    required PrayerLocation location,
    String method = 'karachi',
  }) {
    final today = calculate(
      date: now,
      latitude: location.latitude,
      longitude: location.longitude,
      method: method,
    );

    final tomorrow = calculate(
      date: now.add(const Duration(days: 1)),
      latitude: location.latitude,
      longitude: location.longitude,
      method: method,
    );

    final periods = [
      PrayerPeriod(
        name: 'Fajr',
        start: today.fajr,
        end: today.sunrise,
      ),
      PrayerPeriod(
        name: 'Dhuhr',
        start: today.dhuhr,
        end: today.asr,
      ),
      PrayerPeriod(
        name: 'Asr',
        start: today.asr,
        end: today.maghrib,
      ),
      PrayerPeriod(
        name: 'Maghrib',
        start: today.maghrib,
        end: today.isha,
      ),
      PrayerPeriod(
        name: 'Isha',
        start: today.isha,
        end: tomorrow.fajr,
      ),
    ];

    for (final period in periods) {
      if (!now.isBefore(period.start) && now.isBefore(period.end)) {
        return PrayerCardInfo(
          name: period.name,
          start: period.start,
          end: period.end,
          countdownTarget: period.end,
          isActive: true,
        );
      }
    }

    if (now.isBefore(today.fajr)) {
      return PrayerCardInfo(
        name: 'Fajr',
        start: today.fajr,
        end: today.sunrise,
        countdownTarget: today.fajr,
        isActive: false,
      );
    }

    if (now.isBefore(today.dhuhr)) {
      return PrayerCardInfo(
        name: 'Dhuhr',
        start: today.dhuhr,
        end: today.asr,
        countdownTarget: today.dhuhr,
        isActive: false,
      );
    }

    return PrayerCardInfo(
      name: 'Fajr',
      start: tomorrow.fajr,
      end: tomorrow.sunrise,
      countdownTarget: tomorrow.fajr,
      isActive: false,
    );
  }

  static double _hourAngle(
    double altitudeDegrees,
    double latitude,
    double declination,
  ) {
    final altitude = _radians(altitudeDegrees);

    final numerator = math.sin(altitude) -
        math.sin(latitude) * math.sin(declination);

    final denominator = math.cos(latitude) * math.cos(declination);

    final cosine = (numerator / denominator).clamp(-1.0, 1.0);

    return math.acos(cosine) * 180 / math.pi;
  }

  static DateTime _timeFromMinutes(DateTime date, double minutes) {
    return DateTime(date.year, date.month, date.day).add(
      Duration(minutes: minutes.round()),
    );
  }

  static double _radians(double degrees) {
    return degrees * math.pi / 180;
  }
}
