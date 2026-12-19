import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../controllers/archive_controller.dart';

class ArchivePage extends StatelessWidget {
  const ArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ArchiveController>();

    return Scaffold(
      appBar: MithaqTopBar(title: Text('archive_title'.tr)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: TextField(
              onChanged: (v) => ctrl.searchQuery.value = v,
              decoration: InputDecoration(
                hintText: 'archive_search_hint'.tr,
                prefixIcon: Icon(Icons.search_rounded,
                    size: 18, color: AppColors.textMuted(context)),
              ),
            ),
          ),
          SizedBox(
            height: 32,
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: [
                  _UnitChip(
                    label: 'archive_all_units'.tr,
                    selected: ctrl.selectedUnit.value.isEmpty,
                    onTap: () => ctrl.selectedUnit.value = '',
                  ),
                  ...ctrl.availableUnits.map(
                    (u) => _UnitChip(
                      label: u,
                      selected: ctrl.selectedUnit.value == u,
                      onTap: () => ctrl.selectedUnit.value = u,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Obx(() {
              if (ctrl.isLoading.value) {
                return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2));
              }
              final list = ctrl.filteredItems;
              if (list.isEmpty) {
                return EmptyStateWidget(
                  icon: Icons.inventory_2_outlined,
                  title: 'no_results'.tr,
                );
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                children: [
                  MithaqPanel(
                    child: Column(
                      children: [
                        for (int i = 0; i < list.length; i++) ...[
                          if (i > 0) const Divider(),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${list[i].code} • ${list[i].approvedVersion}',
                                      style: AppTheme.mono(context, fontSize: 11),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 7, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.emeraldTint(context),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                            color: AppColors.emeraldBorder(
                                                context)),
                                      ),
                                      child: Text(
                                        'archive_verified_badge'.tr,
                                        style: const TextStyle(
                                          color: AppColors.emerald,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(list[i].approvedDate,
                                        style: AppTheme.mono(context,
                                            fontSize: 10.5)),
                                  ],
                                ),
                                const SizedBox(height: 7),
                                Text(list[i].title,
                                    style:
                                        Theme.of(context).textTheme.titleSmall),
                                const SizedBox(height: 3),
                                Text(
                                    '${list[i].unitName}  ·  ${list[i].templateName}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Text('sha:${list[i].sha256Short}',
                                        style:
                                            AppTheme.mono(context, fontSize: 10)),
                                    const Spacer(),
                                    InkWell(
                                      onTap: () => AppToast.success(
                                          '${'download'.tr}: ${list[i].code}.pdf'),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.download_outlined,
                                              size: 15,
                                              color: AppColors.primarySoft),
                                          const SizedBox(width: 4),
                                          Text(
                                            'PDF',
                                            style: AppTheme.mono(
                                              context,
                                              fontSize: 11,
                                              color: AppColors.primarySoft,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _UnitChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _UnitChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? AppColors.activePill(context)
                : AppColors.panel(context),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border(context),
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: selected
                      ? AppColors.textPrimary(context)
                      : AppColors.textMuted(context),
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
