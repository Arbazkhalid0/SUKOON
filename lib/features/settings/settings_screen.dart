import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/motif_background.dart';
import '../prayer/prayer_data_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool dark = true;
  bool loadingLocation = false;

  String language = 'English';
  String profileName = '';
  String calculationMethod = 'karachi';

  PrayerLocation? selectedLocation;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final name = await PrayerDataService.loadProfileName();
    final location = await PrayerDataService.loadLocation();
    final method = await PrayerDataService.loadCalculationMethod();

    if (!mounted) return;

    setState(() {
      profileName = name;
      selectedLocation = location;
      calculationMethod = method;
    });
  }

  Future<void> _editProfile() async {
    final controller = TextEditingController(text: profileName);

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.panel,
          title: const Text(
            'Your Profile',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLength: 35,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Enter your name',
              hintStyle: const TextStyle(color: AppColors.muted),
              filled: true,
              fillColor: Colors.white.withOpacity(.06),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.violet,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, controller.text.trim());
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (result == null) return;

    await PrayerDataService.saveProfileName(result);

    if (!mounted) return;

    setState(() {
      profileName = result;
    });

    _message('Profile name saved.');
  }

  Future<void> _selectManualLocation(PrayerLocation location) async {
    await PrayerDataService.saveLocation(location);

    if (!mounted) return;

    setState(() {
      selectedLocation = location;
    });

    _message('Location saved: ${location.name}');
  }

  Future<void> _useGpsLocation() async {
    setState(() {
      loadingLocation = true;
    });

    try {
      final enabled = await Geolocator.isLocationServiceEnabled();

      if (!enabled) {
        throw Exception(
          'Please enable location service on your device.',
        );
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        throw Exception('Location permission was denied.');
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Location permission is blocked. Allow it in browser settings.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );

      final location = PrayerDataService.nearestPlace(
        position.latitude,
        position.longitude,
      );

      await PrayerDataService.saveLocation(location);

      if (!mounted) return;

      setState(() {
        selectedLocation = location;
      });

      _message('GPS location saved.');
    } catch (error) {
      if (mounted) {
        _message(error.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (mounted) {
        setState(() {
          loadingLocation = false;
        });
      }
    }
  }

  Future<void> _changeMethod(String? value) async {
    if (value == null) return;

    await PrayerDataService.saveCalculationMethod(value);

    if (!mounted) return;

    setState(() {
      calculationMethod = value;
    });

    _message('Prayer calculation method updated.');
  }

  void _message(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.panel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MotifBackground(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Make SUKOON feel like yours.',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 20),

          // PROFILE
          GlowCard(
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _editProfile,
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.violet,
                    child: Icon(
                      Icons.person,
                      color: AppColors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profileName.isEmpty
                              ? 'Your Profile'
                              : profileName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text(
                          'Tap to edit your name',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.edit_outlined,
                    color: AppColors.lime,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'PRAYER LOCATION',
            style: TextStyle(
              color: AppColors.lime,
              letterSpacing: 2,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),

          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selected location',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.lime,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        selectedLocation?.name ?? 'No location selected',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: loadingLocation ? null : _useGpsLocation,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.violet,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    icon: loadingLocation
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.my_location_rounded),
                    label: Text(
                      loadingLocation
                          ? 'Finding location...'
                          : 'Use Current GPS Location',
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Or select a location manually',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<PrayerLocation>(
                  value: PrayerDataService.places.any(
                    (place) => place.name == selectedLocation?.name,
                  )
                      ? PrayerDataService.places.firstWhere(
                          (place) =>
                              place.name == selectedLocation?.name,
                        )
                      : null,
                  isExpanded: true,
                  dropdownColor: AppColors.panel,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(.05),
                    hintText: 'Choose city or area',
                    hintStyle: const TextStyle(
                      color: AppColors.muted,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  items: PrayerDataService.places.map((place) {
                    return DropdownMenuItem<PrayerLocation>(
                      value: place,
                      child: Text(
                        place.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (place) {
                    if (place != null) {
                      _selectManualLocation(place);
                    }
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'PRAYER CALCULATION',
            style: TextStyle(
              color: AppColors.lime,
              letterSpacing: 2,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),

          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Calculation method',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: calculationMethod,
                  isExpanded: true,
                  dropdownColor: AppColors.panel,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'karachi',
                      child: Text('University of Islamic Sciences, Karachi'),
                    ),
                    DropdownMenuItem(
                      value: 'isna',
                      child: Text('ISNA'),
                    ),
                    DropdownMenuItem(
                      value: 'mwl',
                      child: Text('Muslim World League'),
                    ),
                  ],
                  onChanged: _changeMethod,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Asr calculation uses the Hanafi method.',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'PREFERENCES',
            style: TextStyle(
              color: AppColors.lime,
              letterSpacing: 2,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),

          GlowCard(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 5,
            ),
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: notifications,
                  activeColor: AppColors.lime,
                  title: const Text('Prayer reminders'),
                  subtitle: const Text(
                    'Gentle notifications',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() => notifications = value);
                  },
                ),
                const Divider(color: AppColors.line),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: dark,
                  activeColor: AppColors.lime,
                  title: const Text('Dark appearance'),
                  subtitle: const Text(
                    'The SUKOON night theme',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() => dark = value);
                  },
                ),
                const Divider(color: AppColors.line),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Language'),
                  subtitle: Text(
                    language,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  leading: const Icon(
                    Icons.language,
                    color: AppColors.purpleLight,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: AppColors.panel,
                      builder: (_) {
                        return SafeArea(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: ['English', 'اردو'].map((item) {
                              return ListTile(
                                title: Text(item),
                                onTap: () {
                                  setState(() => language = item);
                                  Navigator.pop(context);
                                },
                              );
                            }).toList(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'ABOUT',
            style: TextStyle(
              color: AppColors.lime,
              letterSpacing: 2,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),

          GlowCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _row(Icons.cloud_upload_outlined, 'Backup & sync'),
                const Divider(height: 1, color: AppColors.line),
                _row(Icons.privacy_tip_outlined, 'Privacy'),
                const Divider(height: 1, color: AppColors.line),
                _row(Icons.info_outline, 'About SUKOON'),
                const Divider(height: 1, color: AppColors.line),
                _row(Icons.support_agent, 'Help & support'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.purpleLight),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.muted,
      ),
    );
  }
}
