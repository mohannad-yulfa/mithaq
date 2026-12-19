import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

/// Minimalist Toast matching Mithaq Web's #111114 sharp-bordered toast
class AppToast {
  AppToast._();

  static void success(String msg) => _show(msg, AppColors.emerald, Icons.check_circle_outline_rounded);
  static void warning(String msg) => _show(msg, AppColors.amber, Icons.warning_amber_rounded);
  static void error(String msg) => _show(msg, AppColors.red, Icons.error_outline_rounded);
  static void info(String msg) => _show(msg, AppColors.primary, Icons.info_outline_rounded);

  static void _show(String message, Color accent, IconData icon) {
    final isDark = Get.isDarkMode;
    Get.snackbar(
      '',
      message,
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Container(
            width: 3,
            height: 22,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, color: accent, size: 17),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: isDark ? AppColors.darkPanel : AppColors.lightPanel,
      borderColor: isDark ? AppColors.darkBorderStrong : AppColors.lightBorderStrong,
      borderWidth: 1,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }
}
