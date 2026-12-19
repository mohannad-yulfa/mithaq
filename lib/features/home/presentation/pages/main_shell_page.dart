import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../archive/presentation/pages/archive_page.dart';
import '../../../documents/presentation/pages/documents_page.dart';
import '../../../evaluation/presentation/pages/reviews_queue_page.dart';
import '../../../profile/presentation/pages/profile_settings_page.dart';
import '../controllers/home_controller.dart';
import 'home_dashboard_page.dart';

/// Custom razor-thin bottom navigation rail matching Mithaq Web's #0C0C0F sidebar:
/// - 1px top hairline border, 2px crisp #7C3AED active indicator bar, zero Material 3 pill bloat.
class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();

    const pages = [
      HomeDashboardPage(),
      DocumentsPage(),
      ReviewsQueuePage(),
      ArchivePage(),
      ProfileSettingsPage(),
    ];

    return Obx(() {
      final current = homeCtrl.currentTabIndex.value;
      final items = [
        (Icons.grid_view_outlined, Icons.grid_view_rounded, 'nav_home'.tr),
        (Icons.description_outlined, Icons.description_rounded, 'nav_docs'.tr),
        (Icons.fact_check_outlined, Icons.fact_check_rounded, 'nav_reviews'.tr),
        (Icons.inventory_2_outlined, Icons.inventory_2_rounded, 'nav_archive'.tr),
        (Icons.tune_rounded, Icons.tune_rounded, 'nav_profile'.tr),
      ];

      return Scaffold(
        body: IndexedStack(index: current, children: pages),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: AppColors.rail(context),
            border: Border(top: BorderSide(color: AppColors.border(context))),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 58,
              child: Row(
                children: [
                  for (int i = 0; i < items.length; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () => homeCtrl.switchTab(i),
                        child: Column(
                          children: [
                            // 2px crisp top active bar
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              height: 2,
                              width: current == i ? 28 : 0,
                              color: AppColors.primary,
                            ),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    current == i ? items[i].$2 : items[i].$1,
                                    size: 19,
                                    color: current == i
                                        ? AppColors.textPrimary(context)
                                        : AppColors.textMuted(context),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    items[i].$3,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: current == i
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: current == i
                                          ? AppColors.textPrimary(context)
                                          : AppColors.textMuted(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
