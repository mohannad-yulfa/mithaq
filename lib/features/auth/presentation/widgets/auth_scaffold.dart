import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/widgets/mithaq_brand_mark.dart';

/// Precision obsidian auth shell matching Mithaq Web's Login.png (#0E0E10 canvas + #1A1920 hairline card)
class AuthScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? footer;
  final bool showBack;

  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.footer,
    this.showBack = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeCtrl = Get.find<ThemeController>();
    final localeCtrl = Get.find<LocaleController>();

    return Scaffold(
      backgroundColor: AppColors.authCanvas(context),
      body: Stack(
        children: [
          // Ultra-subtle top ambient glow matching Login.png (#0E0E10 -> #100F14)
          Positioned(
            top: -160,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 420,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primaryAuth
                          .withValues(alpha: isDark ? 0.14 : 0.07),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Minimalist top rail utility controls
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: Row(
                    children: [
                      if (showBack)
                        _UtilitySquareButton(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.arrow_back_rounded, size: 17),
                        )
                      else
                        const MithaqWordmark(markSize: 24),
                      const Spacer(),
                      Obx(
                        () => _UtilitySquareButton(
                          onTap: localeCtrl.toggleLocale,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              localeCtrl.isArabic ? 'EN' : 'عربي',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.textPrimary(context),
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Obx(
                        () => _UtilitySquareButton(
                          onTap: themeCtrl.toggleTheme,
                          child: Icon(
                            themeCtrl.isDarkMode
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 12),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 404),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.authCard(context),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.borderStrong(context),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Compact M brand square inside card header
                                  Row(
                                    children: [
                                      const MithaqBrandMark(
                                        size: 32,
                                        color: AppColors.primaryAuth,
                                      ),
                                      const SizedBox(width: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'app_name'.tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          Text(
                                            'app_tagline'.tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    child: Divider(),
                                  ),
                                  Text(
                                    title,
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    subtitle,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 20),
                                  child,
                                ],
                              ),
                            ),
                            if (footer != null) ...[
                              const SizedBox(height: 16),
                              footer!,
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UtilitySquareButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  const _UtilitySquareButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        height: 34,
        constraints: const BoxConstraints(minWidth: 34),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.panel(context),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: AppColors.borderStrong(context)),
        ),
        child: child,
      ),
    );
  }
}
