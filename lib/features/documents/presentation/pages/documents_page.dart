import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../controllers/document_controller.dart';
import '../widgets/document_row_tile.dart';

class DocumentsPage extends StatefulWidget {
  const DocumentsPage({super.key});

  @override
  State<DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends State<DocumentsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _docCtrl = Get.find<DocumentController>();

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MithaqTopBar(
        title: Text('documents_title'.tr),
        bottom: TabBar(
          controller: _tabCtrl,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: AppColors.primary,
          indicatorWeight: 2,
          labelColor: AppColors.textPrimary(context),
          unselectedLabelColor: AppColors.textMuted(context),
          dividerHeight: 0,
          labelStyle: Theme.of(context).textTheme.titleSmall,
          tabs: [
            Tab(height: 40, text: 'tab_documents'.tr),
            Tab(height: 40, text: 'tab_my_tasks'.tr),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildDocumentsTab(context),
          _buildTasksTab(context),
        ],
      ),
    );
  }

  Widget _buildDocumentsTab(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
          child: TextField(
            onChanged: (v) => _docCtrl.searchQuery.value = v,
            decoration: InputDecoration(
              hintText: 'search_documents'.tr,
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
                _FilterTab(
                  label: 'all'.tr,
                  selected: _docCtrl.selectedFilter.value == null,
                  onTap: () => _docCtrl.selectedFilter.value = null,
                ),
                ...DocumentStatus.values.map(
                  (s) => _FilterTab(
                    label: _statusLabel(s),
                    selected: _docCtrl.selectedFilter.value == s,
                    onTap: () => _docCtrl.selectedFilter.value = s,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Obx(() {
            if (_docCtrl.isLoading.value) {
              return const Center(child: CircularProgressIndicator(strokeWidth: 2));
            }
            final items = _docCtrl.filteredDocuments;
            if (items.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.description_outlined,
                title: 'no_results'.tr,
              );
            }
            return RefreshIndicator(
              onRefresh: _docCtrl.loadAll,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                children: [
                  MithaqPanel(
                    child: Column(
                      children: [
                        // Minimalist table header row
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 9),
                          decoration: BoxDecoration(
                            color: AppColors.rail(context),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(7),
                            ),
                          ),
                          child: Row(
                            children: [
                              Text('col_document'.tr,
                                  style: Theme.of(context).textTheme.labelSmall),
                              const Spacer(),
                              Text('col_status'.tr,
                                  style: Theme.of(context).textTheme.labelSmall),
                            ],
                          ),
                        ),
                        const Divider(),
                        for (int i = 0; i < items.length; i++) ...[
                          if (i > 0) const Divider(),
                          DocumentRowTile(
                            document: items[i],
                            onTap: () => Get.toNamed(
                              AppRoutes.documentDetails,
                              arguments: items[i].id,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildTasksTab(BuildContext context) {
    return Obx(() {
      if (_docCtrl.tasks.isEmpty) {
        return EmptyStateWidget(
          icon: Icons.task_alt_rounded,
          title: 'no_results'.tr,
        );
      }
      return ListView(
        padding: const EdgeInsets.all(14),
        children: [
          MithaqPanel(
            child: Column(
              children: [
                for (int i = 0; i < _docCtrl.tasks.length; i++) ...[
                  if (i > 0) const Divider(),
                  InkWell(
                    onTap: () => Get.toNamed(
                      AppRoutes.documentDetails,
                      arguments: _docCtrl.tasks[i].documentId,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(
                              _docCtrl.tasks[i].isCompleted
                                  ? Icons.check_box_rounded
                                  : Icons.check_box_outline_blank_rounded,
                              size: 18,
                              color: _docCtrl.tasks[i].isCompleted
                                  ? AppColors.emerald
                                  : AppColors.amber,
                            ),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      _docCtrl.tasks[i].documentCode,
                                      style: AppTheme.mono(context, fontSize: 10.5),
                                    ),
                                    const Spacer(),
                                    Text(
                                      _docCtrl.tasks[i].dueDate,
                                      style: AppTheme.mono(context, fontSize: 10.5),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(_docCtrl.tasks[i].sectionTitle,
                                    style: Theme.of(context).textTheme.titleSmall),
                                const SizedBox(height: 2),
                                Text(_docCtrl.tasks[i].documentTitle,
                                    style: Theme.of(context).textTheme.bodySmall),
                                const SizedBox(height: 8),
                                StatusBadge(
                                    status: _docCtrl.tasks[i].documentStatus),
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
    });
  }

  String _statusLabel(DocumentStatus s) => switch (s) {
        DocumentStatus.draft => 'status_draft'.tr,
        DocumentStatus.underReview => 'status_under_review'.tr,
        DocumentStatus.changesRequested => 'status_changes_requested'.tr,
        DocumentStatus.approved => 'status_approved'.tr,
        DocumentStatus.rejected => 'status_rejected'.tr,
      };
}

class _FilterTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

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
