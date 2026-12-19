import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/utils/app_dialogs.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_toggle.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

class ProfileSettingsPage extends StatefulWidget {
  const ProfileSettingsPage({super.key});

  @override
  State<ProfileSettingsPage> createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  bool _fcmEnabled = true;

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final themeCtrl = Get.find<ThemeController>();
    final localeCtrl = Get.find<LocaleController>();

    return Scaffold(
      appBar: MithaqTopBar(title: Text('profile_title'.tr)),
      body: Obx(() {
        final user = authCtrl.currentUser.value;
        return ListView(
          padding: const EdgeInsets.all(14),
          children: [
            _SectionLabel('section_identity'.tr),
            MithaqPanel(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.primaryTint(context),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color:
                                    AppColors.primary.withValues(alpha: 0.45)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            user.fullName.isNotEmpty ? user.fullName[0] : 'M',
                            style: const TextStyle(
                              color: AppColors.primarySoft,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.fullName,
                                  style: Theme.of(context).textTheme.titleSmall),
                              Text(user.email,
                                  style: AppTheme.mono(context, fontSize: 11)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.hover(context),
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: AppColors.border(context)),
                          ),
                          child: Text(
                            authCtrl.currentRoleLabel,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  _KeyValueRow('organization'.tr, user.tenantName),
                  const Divider(),
                  _KeyValueRow('unit'.tr, user.unitName),
                ],
              ),
            ),
            const SizedBox(height: 18),

            _SectionLabel('section_preferences'.tr),
            MithaqPanel(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('dark_mode'.tr,
                                  style: Theme.of(context).textTheme.titleSmall),
                              const SizedBox(height: 2),
                              Text('dark_mode_desc'.tr,
                                  style: Theme.of(context).textTheme.labelSmall),
                            ],
                          ),
                        ),
                        MithaqToggle(
                          value: themeCtrl.isDarkMode,
                          onChanged: themeCtrl.setDarkMode,
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('language'.tr,
                                  style: Theme.of(context).textTheme.titleSmall),
                              const SizedBox(height: 2),
                              Text(
                                localeCtrl.isArabic
                                    ? 'العربية · IBM Plex Sans Arabic'
                                    : 'English · Inter',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            _LangBtn(
                              label: 'عربي',
                              active: localeCtrl.isArabic,
                              onTap: () => localeCtrl.setArabic(true),
                            ),
                            const SizedBox(width: 6),
                            _LangBtn(
                              label: 'EN',
                              active: !localeCtrl.isArabic,
                              onTap: () => localeCtrl.setArabic(false),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('push_notifications'.tr,
                                  style: Theme.of(context).textTheme.titleSmall),
                              const SizedBox(height: 2),
                              Text('push_desc'.tr,
                                  style: Theme.of(context).textTheme.labelSmall),
                            ],
                          ),
                        ),
                        MithaqToggle(
                          value: _fcmEnabled,
                          onChanged: (v) => setState(() => _fcmEnabled = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            _SectionLabel('section_demo'.tr),
            MithaqPanel(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('demo_role_desc'.tr,
                      style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ('evaluator', 'role_evaluator'.tr),
                      ('initiator', 'role_initiator'.tr),
                      ('contributor', 'role_contributor'.tr),
                    ].map((r) {
                      final active = user.role == r.$1;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 6),
                          child: InkWell(
                            onTap: () => authCtrl.switchDemoRole(r.$1),
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.hover(context),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.border(context),
                                ),
                              ),
                              child: Text(
                                r.$2,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: active
                                      ? Colors.white
                                      : AppColors.textSecondary(context),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Destructive Sign Out Row
            MithaqPanel(
              borderColor: AppColors.redBorder(context),
              color: AppColors.redTint(context),
              child: InkWell(
                onTap: () async {
                  final ok = await AppDialogs.showConfirmation(
                    context: context,
                    title: 'logout_confirm_title'.tr,
                    body: 'logout_confirm_body'.tr,
                    confirmLabel: 'logout'.tr,
                    accentColor: AppColors.redButton,
                    calloutBg: AppColors.redTint(context),
                    calloutBorder: AppColors.redBorder(context),
                    icon: Icons.logout_rounded,
                  );
                  if (ok) authCtrl.logout();
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded,
                          size: 16, color: AppColors.red),
                      const SizedBox(width: 8),
                      Text(
                        'logout'.tr,
                        style: const TextStyle(
                          color: AppColors.red,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                'MITHAQ PLATFORM · v${AppConstants.appVersion}',
                style: AppTheme.mono(context, fontSize: 10),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 2, right: 2),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  final String label;
  final String value;
  const _KeyValueRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const Spacer(),
          Text(value, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}

class _LangBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _LangBtn(
      {required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.hover(context),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.border(context),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : AppColors.textSecondary(context),
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
