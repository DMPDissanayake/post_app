import 'package:flutter/material.dart';

import '../../utils/enums.dart';

class AppColors {
  static ThemeType _currentTheme = ThemeType.LIGHT;

  AppColors({
    required this.primary1,
    required this.primary2,
    required this.white,
    required this.secondary,
    required this.onSurface,
    required this.line,
    required this.critical,
    required this.warning,
    required this.success,
    required this.surface,

  });

  Color primary1;
  Color primary2;
  Color white;
  Color secondary;
  Color onSurface;
  Color line;
  Color critical;
  Color warning;
  Color success;
  Color surface;


  static AppColors initColors() {
    if (_currentTheme == ThemeType.LIGHT) {
      return initializeLightColors();
    } else {
      return initializeDarkColors();
    }
  }

  static void setTheme(ThemeType theme) {
    _currentTheme = theme;
  }

  static AppColors initializeLightColors() {
    return AppColors(
      primary1: const Color(0xFF41AC85),
      primary2: const Color(0xFF093726),
      white: const Color(0xFFFFFFFF),
      secondary: const Color(0xFF6C6C78),
      onSurface: const Color(0xFF131317),
      line: const Color(0xFFE5E5E5),
      critical: const Color(0xFFEB5A5A),
      warning: const Color(0xFFFABE3C),
      success: const Color(0xFFA4D325),
      surface: const Color(0xFFA4D325),
     
    );
  }

  static AppColors initializeDarkColors() {
    return AppColors(
      primary1: const Color(0xFF41AC85),
      primary2: const Color(0xFF093726),
      white: const Color(0xFFFFFFFF),
      secondary: const Color(0xFF6C6C78),
      onSurface: const Color(0xFF131317),
      line: const Color(0xFFE5E5E5),
      critical: const Color(0xFFEB5A5A),
      warning: const Color(0xFFFABE3C),
      success: const Color(0xFFA4D325),
      surface: const Color(0xFFA4D325),
  
    );
  }
}
