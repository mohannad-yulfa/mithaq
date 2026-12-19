import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../widgets/mithaq_modal_shell.dart';

class AppDialogs {
  AppDialogs._();

  static Future<bool> showConfirmation({
    required BuildContext context,
    required String title,
    required String body,
    required String confirmLabel,
    Color accentColor = AppColors.primary,
    Color? calloutBg,
    Color? calloutBorder,
    IconData icon = Icons.info_outline_rounded,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => MithaqModalShell(
        title: title,
        body: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: calloutBg ?? AppColors.primaryTint(ctx),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: calloutBorder ?? accentColor.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: accentColor, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(body, style: Theme.of(ctx).textTheme.bodyMedium),
              ),
            ],
          ),
        ),
        footer: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            OutlinedButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text('cancel'.tr),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: accentColor),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(confirmLabel),
            ),
          ],
        ),
      ),
    );
    return result ?? false;
  }
}
