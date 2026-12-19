import 'package:flutter/material.dart';
import 'app_colors.dart';
class AppTheme {
 static ThemeData get dark => ThemeData(
  brightness: Brightness.dark, scaffoldBackgroundColor: AppColors.black,
  colorScheme: const ColorScheme.dark(primary: AppColors.violet, secondary: AppColors.lime, surface: AppColors.panel),
  fontFamily: 'Roboto', useMaterial3: true,
  appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: AppColors.white),
  cardTheme: CardThemeData(color: AppColors.panel, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
 );
}
