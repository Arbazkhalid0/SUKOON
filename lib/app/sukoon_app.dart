import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/home/home_shell.dart';

class SukoonApp extends StatelessWidget {
  const SukoonApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SUKOON', debugShowCheckedModeBanner: false,
    theme: AppTheme.dark, home: const HomeShell(),
  );
}
