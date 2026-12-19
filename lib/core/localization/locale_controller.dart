import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class LocaleController extends GetxController {
  final SharedPreferences _prefs;
  final Rx<Locale> locale = const Locale('ar', 'SY').obs;

  LocaleController(this._prefs) {
    final saved = _prefs.getString(AppConstants.localeKey);
    locale.value =
        saved == 'en' ? const Locale('en', 'US') : const Locale('ar', 'SY');
  }

  bool get isArabic => locale.value.languageCode == 'ar';

  Future<void> toggleLocale() async => setArabic(!isArabic);

  Future<void> setArabic(bool arabic) async {
    locale.value =
        arabic ? const Locale('ar', 'SY') : const Locale('en', 'US');
    await _prefs.setString(AppConstants.localeKey, arabic ? 'ar' : 'en');
    Get.updateLocale(locale.value);
  }
}
