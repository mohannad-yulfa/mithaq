import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class ThemeController extends GetxController {
  final SharedPreferences _prefs;
  final Rx<ThemeMode> themeMode = ThemeMode.dark.obs;

  ThemeController(this._prefs) {
    final saved = _prefs.getString(AppConstants.themeKey);
    themeMode.value = saved == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  bool get isDarkMode => themeMode.value == ThemeMode.dark;

  Future<void> toggleTheme() async => setDarkMode(!isDarkMode);

  Future<void> setDarkMode(bool dark) async {
    themeMode.value = dark ? ThemeMode.dark : ThemeMode.light;
    await _prefs.setString(AppConstants.themeKey, dark ? 'dark' : 'light');
  }
}
