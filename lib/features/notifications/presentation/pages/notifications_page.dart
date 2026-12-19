import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../controllers/notification_controller.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<NotificationController>();

    return Scaffold(
      appBar: MithaqTopBar(
        showBack: true,
        title: Text('notifications_title'.tr),
        actions: [
          TextButton(
            onPressed: ctrl.markAllAsRead,
            child: Text(
              'mark_all_read'.tr,
              style: const TextStyle(
                  color: AppColors.primarySoft, fontSize: 12),
            ),
          ),
        ],
      ),
      body: Obx(() {
        final list = ctrl.filtered;
        if (list.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.notifications_none_rounded,
            title: 'no_notifications'.tr,
          );
        }
        return ListView(
          padding: const EdgeInsets.all(14),
          children: [
            Row(
              children: [
                _Pill(
                  label: 'all'.tr,
                  active: !ctrl.unreadOnly.value,
                  onTap: () => ctrl.unreadOnly.value = false,
                ),
                const SizedBox(width: 8),
                _Pill(
                  label: '${'unread_only'.tr} (${ctrl.unreadCount})',
                  active: ctrl.unreadOnly.value,
                  onTap: () => ctrl.unreadOnly.value = true,
                ),
              ],
            ),
            const SizedBox(height: 12),
            MithaqPanel(
              child: Column(
                children: [
                  for (int i = 0; i < list.length; i++) ...[
                    if (i > 0) const Divider(),
                    InkWell(
                      onTap: () => ctrl.openNotification(list[i]),
                      child: Container(
                        color: list[i].isRead
                            ? Colors.transparent
                            : AppColors.primaryTint(context),
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: list[i].isRead
                                      ? AppColors.borderStrong(context)
                                      : AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(list[i].title,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall),
                                      ),
                                      Text(list[i].createdAt,
                                          style: AppTheme.mono(context,
                                              fontSize: 10)),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(list[i].body,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _Pill({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active
              ? AppColors.activePill(context)
              : AppColors.panel(context),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.border(context),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: active
                    ? AppColors.textPrimary(context)
                    : AppColors.textMuted(context),
              ),
        ),
      ),
    );
  }
}
