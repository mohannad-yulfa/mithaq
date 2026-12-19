import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/widgets/mithaq_brand_mark.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../archive/presentation/controllers/archive_controller.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../documents/presentation/controllers/document_controller.dart';
import '../../../documents/presentation/widgets/document_row_tile.dart';
import '../../../evaluation/presentation/controllers/evaluation_controller.dart';
import '../../../notifications/presentation/controllers/notification_controller.dart';
import '../controllers/home_controller.dart';
import '../widgets/join_code_modal.dart';

/// Directly modeled after Mithaq Web's "Organization Overview (Tenant Admin).png":
/// - 54px top rail with geometric M mark + breadcrumb + theme/notifications
/// - Flat #111114 overview summary panel with exact 4px #7C3AED progress bar
/// - Unified 2x2 hairline Bento metrics matrix (zero detached bubbly cards)
/// - Unified bordered Active Document Queue table
class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final homeCtrl = Get.find<HomeController>();
    final docCtrl = Get.find<DocumentController>();
    final evalCtrl = Get.find<EvaluationController>();
    final archiveCtrl = Get.find<ArchiveController>();
    final notifCtrl = Get.find<NotificationController>();
    final themeCtrl = Get.find<ThemeController>();

    return Scaffold(
      appBar: MithaqTopBar(
        title: Row(
          children: [
            const MithaqBrandMark(size: 24),
            const SizedBox(width: 9),
            Text('app_name'.tr, style: Theme.of(context).textTheme.titleMedium),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text('/',
                  style: TextStyle(color: AppColors.textMuted(context))),
            ),
            Text(
              'nav_home'.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        actions: [
          Obx(
            () => IconButton(
              onPressed: themeCtrl.toggleTheme,
              icon: Icon(
                themeCtrl.isDarkMode
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                size: 19,
              ),
            ),
          ),
          Obx(() {
            final unread = notifCtrl.unreadCount;
            return IconButton(
              onPressed: () => Get.toNamed(AppRoutes.notifications),
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.notifications_none_rounded, size: 21),
                  if (unread > 0)
                    Positioned(
                      top: -1,
                      right: -1,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            docCtrl.loadAll(),
            evalCtrl.loadReviews(),
            archiveCtrl.loadArchive(),
            notifCtrl.loadNotifications(),
          ]);
        },
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            // 1. Workspace Status Panel (matching Organization Overview top panel + 4px violet progress bar)
            Obx(() {
              final user = authCtrl.currentUser.value;
              final total = docCtrl.documents.length;
              final avgProgress = total == 0
                  ? 0.0
                  : docCtrl.documents
                          .map((d) => d.progress)
                          .reduce((a, b) => a + b) /
                      total;
              return MithaqPanel(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.tenantName,
                                  style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text('${user.fullName} · ${user.unitName}',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primaryTint(context),
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Text(
                            authCtrl.currentRoleLabel,
                            style: const TextStyle(
                              color: AppColors.primarySoft,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text('cycle_completion'.tr,
                            style: Theme.of(context).textTheme.labelSmall),
                        const Spacer(),
                        Text(
                          '${(avgProgress * 100).round()}%',
                          style: AppTheme.mono(
                            context,
                            fontSize: 11.5,
                            color: AppColors.textPrimary(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    // Exact 4px #7C3AED progress bar from Organization Overview
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: avgProgress,
                        minHeight: 4,
                        backgroundColor: AppColors.border(context),
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 12),

            // 2. Unified 2x2 Hairline Bento Metrics Matrix (Zero bubbly floating cards!)
            Obx(
              () => MithaqPanel(
                child: Column(
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                            child: _BentoCell(
                              label: 'stat_active_docs'.tr,
                              value: '${docCtrl.documents.length}',
                              dotColor: AppColors.primary,
                              onTap: () => homeCtrl.switchTab(1),
                            ),
                          ),
                          VerticalDivider(
                              width: 1,
                              thickness: 1,
                              color: AppColors.border(context)),
                          Expanded(
                            child: _BentoCell(
                              label: 'stat_my_tasks'.tr,
                              value:
                                  '${docCtrl.tasks.where((t) => !t.isCompleted).length}',
                              dotColor: AppColors.amber,
                              onTap: () => homeCtrl.switchTab(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                            child: _BentoCell(
                              label: 'stat_pending_reviews'.tr,
                              value: '${evalCtrl.assignedReviews.length}',
                              dotColor: AppColors.primarySoft,
                              onTap: () => homeCtrl.switchTab(2),
                            ),
                          ),
                          VerticalDivider(
                              width: 1,
                              thickness: 1,
                              color: AppColors.border(context)),
                          Expanded(
                            child: _BentoCell(
                              label: 'stat_approved_archive'.tr,
                              value: '${archiveCtrl.items.length}',
                              dotColor: AppColors.emerald,
                              onTap: () => homeCtrl.switchTab(3),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 3. Compact Action Toolbar (Matching Mithaq Web's compact action strip)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => JoinCodeModal.show(context),
                    icon: const Icon(Icons.key_outlined, size: 15),
                    label: Text('join_via_code'.tr,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => homeCtrl.switchTab(2),
                    icon: const Icon(Icons.fact_check_outlined, size: 15),
                    label: Text('nav_reviews'.tr,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 4. Unified Active Document Queue Table
            MithaqPanel(
              child: Column(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.rail(context),
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(7)),
                    ),
                    child: Row(
                      children: [
                        Text('active_queue'.tr,
                            style: Theme.of(context).textTheme.titleSmall),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => homeCtrl.switchTab(1),
                          child: Text(
                            'view_all'.tr,
                            style: const TextStyle(
                              color: AppColors.primarySoft,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Obx(() {
                    final recent = docCtrl.documents.take(3).toList();
                    return Column(
                      children: [
                        for (int i = 0; i < recent.length; i++) ...[
                          if (i > 0) const Divider(),
                          DocumentRowTile(
                            document: recent[i],
                            onTap: () => Get.toNamed(
                              AppRoutes.documentDetails,
                              arguments: recent[i].id,
                            ),
                          ),
                        ],
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BentoCell extends StatelessWidget {
  final String label;
  final String value;
  final Color dotColor;
  final VoidCallback onTap;

  const _BentoCell({
    required this.label,
    required this.value,
    required this.dotColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration:
                      BoxDecoration(color: dotColor, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: AppTheme.mono(
                context,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
