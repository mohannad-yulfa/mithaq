import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/localization/locale_controller.dart';
import 'core/network/api_client.dart';
import 'core/storage/token_storage.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final prefs = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(prefs, permanent: true);
  Get.put<TokenStorage>(TokenStorage(), permanent: true);
  Get.put<ThemeController>(ThemeController(prefs), permanent: true);
  Get.put<LocaleController>(LocaleController(prefs), permanent: true);
  Get.put<ApiClient>(ApiClient(Get.find<TokenStorage>()), permanent: true);

  runApp(const MithaqApp());
}
