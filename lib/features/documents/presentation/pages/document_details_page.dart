import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/document_entities.dart';
import '../controllers/document_controller.dart';
import '../widgets/completeness_check_modal.dart';
import '../widgets/upload_version_modal.dart';

class DocumentDetailsPage extends StatefulWidget {
  const DocumentDetailsPage({super.key});

  @override
  State<DocumentDetailsPage> createState() => _DocumentDetailsPageState();
}

class _DocumentDetailsPageState extends State<DocumentDetailsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _docCtrl = Get.find<DocumentController>();
  late final String _docId;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    _docId = (Get.arguments as String?) ?? 'doc-01';
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final doc = _docCtrl.findById(_docId);
      if (doc == null) {
        return Scaffold(
          appBar: MithaqTopBar(showBack: true, title: const SizedBox.shrink()),
          body: EmptyStateWidget(
            icon: Icons.description_outlined,
            title: 'no_results'.tr,
          ),
        );
      }

      final canSubmit = doc.status == DocumentStatus.draft ||
          doc.status == DocumentStatus.changesRequested;

      return Scaffold(
        appBar: MithaqTopBar(
          showBack: true,
          title: Row(
            children: [
              Text(doc.code, style: AppTheme.mono(context, fontSize: 12.5,
                  color: AppColors.textPrimary(context))),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.hover(context),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Text(doc.currentVersion,
                    style: AppTheme.mono(context, fontSize: 10.5)),
              ),
            ],
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.ios_share_outlined, size: 19),
              color: AppColors.panel(context),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: AppColors.borderStrong(context)),
              ),
              onSelected: (fmt) =>
                  AppToast.success('${'export_success'.tr} ($fmt)'),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'PDF', child: Text('export_pdf'.tr)),
                PopupMenuItem(value: 'DOCX', child: Text('export_docx'.tr)),
              ],
            ),
          ],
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
              Tab(height: 40, text: 'doc_overview'.tr),
              Tab(height: 40, text: '${'doc_versions'.tr} (${doc.versions.length})'),
              Tab(height: 40, text: 'doc_activity'.tr),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabCtrl,
          children: [
            _buildOverview(context, doc),
            _buildVersions(context, doc),
            _buildActivity(context, doc),
          ],
        ),
        bottomNavigationBar: canSubmit
            ? Container(
                decoration: BoxDecoration(
                  color: AppColors.rail(context),
                  border:
                      Border(top: BorderSide(color: AppColors.border(context))),
                ),
                padding: EdgeInsets.fromLTRB(
                    14, 10, 14, MediaQuery.of(context).padding.bottom + 10),
                child: Row(
                  children: [
                    if (doc.supportsExternalUpload) ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              UploadVersionModal.show(context, doc.id),
                          icon: const Icon(Icons.upload_file_outlined, size: 16),
                          label: Text('upload_new_version'.tr,
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            CompletenessCheckModal.show(context, doc),
                        icon: const Icon(Icons.ac_unit_rounded, size: 15),
                        label: Text('submit_for_review'.tr,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                ),
              )
            : null,
      );
    });
  }

  Widget _buildOverview(BuildContext context, DocumentEntity doc) {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        // Structured Key-Value Header Panel (matching Application Review)
        MithaqPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        StatusBadge(status: doc.status),
                        const Spacer(),
                        Text(doc.updatedAt,
                            style: AppTheme.mono(context, fontSize: 10.5)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(doc.title,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text('${doc.templateName}  ·  ${doc.unitName}',
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              const Divider(),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('next_action'.tr,
                                style: Theme.of(context).textTheme.labelSmall),
                            const SizedBox(height: 4),
                            Text(doc.nextAction,
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                      ),
                    ),
                    VerticalDivider(
                        width: 1, thickness: 1, color: AppColors.border(context)),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('responsible'.tr,
                                style: Theme.of(context).textTheme.labelSmall),
                            const SizedBox(height: 4),
                            Text(doc.responsibleParty,
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Sections Checklist Table
        MithaqPanel(
          child: Column(
            children: [
              for (int i = 0; i < doc.sections.length; i++) ...[
                if (i > 0) const Divider(),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            doc.sections[i].isCompleted
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 16,
                            color: doc.sections[i].isCompleted
                                ? AppColors.emerald
                                : AppColors.amber,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(doc.sections[i].title,
                                style: Theme.of(context).textTheme.titleSmall),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(doc.sections[i].contentSnippet,
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 6),
                      Text(
                        '${'responsible'.tr}: ${doc.sections[i].assigneeName}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.primarySoft,
                            ),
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
  }

  Widget _buildVersions(BuildContext context, DocumentEntity doc) {
    if (doc.versions.isEmpty) {
      return EmptyStateWidget(
        icon: Icons.history_rounded,
        title: 'no_results'.tr,
      );
    }
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.panel(context),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: AppColors.border(context)),
          ),
          child: Row(
            children: [
              const Icon(Icons.lock_outline_rounded,
                  size: 15, color: AppColors.primarySoft),
              const SizedBox(width: 8),
              Expanded(
                child: Text('read_only_versions'.tr,
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            ],
          ),
        ),
        MithaqPanel(
          child: Column(
            children: [
              for (int i = 0; i < doc.versions.length; i++) ...[
                if (i > 0) const Divider(),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primaryTint(context),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Text(
                              doc.versions[i].versionNumber,
                              style: AppTheme.mono(
                                context,
                                fontSize: 11,
                                color: AppColors.primarySoft,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (doc.versions[i].isFrozen) ...[
                            const SizedBox(width: 6),
                            Text('FROZEN',
                                style: AppTheme.mono(context,
                                    fontSize: 10, color: AppColors.primarySoft)),
                          ],
                          const Spacer(),
                          Text(doc.versions[i].uploadedAt,
                              style: AppTheme.mono(context, fontSize: 10.5)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(doc.versions[i].fileName,
                          style: Theme.of(context).textTheme.titleSmall),
                      const SizedBox(height: 3),
                      Text(doc.versions[i].notes,
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${doc.versions[i].uploadedBy} · ${doc.versions[i].fileSize} · sha:${doc.versions[i].sha256Short}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.mono(context, fontSize: 10),
                            ),
                          ),
                          InkWell(
                            onTap: () => AppToast.success(
                                '${'download'.tr}: ${doc.versions[i].fileName}'),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(Icons.download_outlined,
                                  size: 18,
                                  color: AppColors.textPrimary(context)),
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
  }

  Widget _buildActivity(BuildContext context, DocumentEntity doc) {
    // Styled directly after Platform Audit Logs.png
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        MithaqPanel(
          child: Column(
            children: [
              for (int i = 0; i < doc.activityLogs.length; i++) ...[
                if (i > 0) const Divider(),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.hover(context),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                  color: AppColors.borderStrong(context)),
                            ),
                            child: Text(
                              doc.activityLogs[i].actionTitle,
                              style: AppTheme.mono(
                                context,
                                fontSize: 10,
                                color: AppColors.primarySoft,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(doc.activityLogs[i].timestamp,
                              style: AppTheme.mono(context, fontSize: 10.5)),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Text(doc.activityLogs[i].details,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text(doc.activityLogs[i].actorName,
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
