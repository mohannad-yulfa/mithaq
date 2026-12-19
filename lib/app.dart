import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'core/constants/app_colors.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

class MithaqApp extends StatelessWidget {
  const MithaqApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return Obx(() {
      final isArabic = localeController.isArabic;
      final isDark = themeController.isDarkMode;

      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarColor:
              isDark ? AppColors.darkRail : AppColors.lightRail,
          systemNavigationBarIconBrightness:
              isDark ? Brightness.light : Brightness.dark,
        ),
      );

      return GetMaterialApp(
        title: 'Mithaq',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme(isArabic: isArabic),
        darkTheme: AppTheme.darkTheme(isArabic: isArabic),
        themeMode: themeController.themeMode.value,
        translations: AppTranslations(),
        locale: localeController.locale.value,
        fallbackLocale: const Locale('ar', 'SY'),
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
        defaultTransition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 180),
      );
    });
  }
}
