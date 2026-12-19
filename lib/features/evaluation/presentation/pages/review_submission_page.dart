import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../controllers/evaluation_controller.dart';
import '../widgets/decision_modals.dart';
import '../widgets/local_ai_assistant_sheet.dart';
import '../widgets/visual_diff_view.dart';

class ReviewSubmissionPage extends StatefulWidget {
  const ReviewSubmissionPage({super.key});

  @override
  State<ReviewSubmissionPage> createState() => _ReviewSubmissionPageState();
}

class _ReviewSubmissionPageState extends State<ReviewSubmissionPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _evalCtrl = Get.find<EvaluationController>();
  final _noteCtrl = TextEditingController();
  late final String _evalId;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    _evalId = (Get.arguments as String?) ?? 'eval-01';
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _decide(String decision) async {
    final comment = await DecisionModals.showDecisionDialog(
      context: context,
      decision: decision,
    );
    if (comment == null) return;
    await _evalCtrl.submitDecision(
      evaluationId: _evalId,
      decision: decision,
      comment: comment,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final item = _evalCtrl.findById(_evalId);
      if (item == null) {
        return Scaffold(
          appBar: MithaqTopBar(showBack: true, title: const SizedBox.shrink()),
          body: EmptyStateWidget(
            icon: Icons.fact_check_outlined,
            title: 'no_results'.tr,
          ),
        );
      }

      return Scaffold(
        appBar: MithaqTopBar(
          showBack: true,
          title: Text('${item.code} • ${item.versionNumber}',
              style: AppTheme.mono(context,
                  fontSize: 12.5, color: AppColors.textPrimary(context))),
          actions: [
            // Compact Local AI pill button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: InkWell(
                onTap: () => LocalAiAssistantSheet.show(context, item.id),
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primaryTint(context),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.45)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome_outlined,
                          size: 14, color: AppColors.primarySoft),
                      const SizedBox(width: 5),
                      Text(
                        'local_ai_btn'.tr,
                        style: const TextStyle(
                          color: AppColors.primarySoft,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'save_progress'.tr,
              onPressed: () => _evalCtrl.saveProgress(item.id),
              icon: const Icon(Icons.bookmark_border_rounded, size: 19),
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
              Tab(height: 40, text: 'tab_preview'.tr),
              Tab(height: 40, text: 'tab_visual_diff'.tr),
              Tab(height: 40, text: '${'tab_notes'.tr} (${item.notes.length})'),
            ],
          ),
        ),
        body: Column(
          children: [
            // Frozen Record Strip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.panel(context),
                border:
                    Border(bottom: BorderSide(color: AppColors.border(context))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('frozen_badge'.tr,
                          style: AppTheme.mono(context,
                              fontSize: 10, color: AppColors.primarySoft)),
                      const Spacer(),
                      StatusBadge(status: item.status),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(item.title,
                      style: Theme.of(context).textTheme.titleSmall),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  // Preview Tab
                  ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      MithaqPanel(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Row(
                          children: [
                            const Icon(Icons.picture_as_pdf_outlined,
                                size: 18, color: AppColors.red),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(item.pdfFileName,
                                  style: Theme.of(context).textTheme.titleSmall),
                            ),
                            InkWell(
                              onTap: () => AppToast.info(
                                  '${'download'.tr}: ${item.pdfFileName}'),
                              child: Text(
                                'download'.tr,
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
                      const SizedBox(height: 12),
                      MithaqPanel(
                        child: Column(
                          children: [
                            for (int i = 0;
                                i < item.contentParagraphs.length;
                                i++) ...[
                              if (i > 0) const Divider(),
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Text(item.contentParagraphs[i],
                                    style:
                                        Theme.of(context).textTheme.bodyMedium),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Visual Diff Tab
                  VisualDiffView(
                    currentVersion: item.versionNumber,
                    previousVersion: item.previousVersionNumber,
                    lines: item.diffLines,
                  ),
                  // Notes Tab
                  ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _noteCtrl,
                              decoration:
                                  InputDecoration(hintText: 'add_note_hint'.tr),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            height: 44,
                            width: 44,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              onPressed: () {
                                if (_noteCtrl.text.trim().isNotEmpty) {
                                  _evalCtrl.addNote(item.id, item.versionNumber,
                                      _noteCtrl.text.trim());
                                  _noteCtrl.clear();
                                }
                              },
                              child: const Icon(Icons.send_rounded, size: 17),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (item.notes.isNotEmpty)
                        MithaqPanel(
                          child: Column(
                            children: [
                              for (int i = 0; i < item.notes.length; i++) ...[
                                if (i > 0) const Divider(),
                                Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(item.notes[i].sectionTitle,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall
                                                  ?.copyWith(
                                                      color: AppColors
                                                          .primarySoft)),
                                          const Spacer(),
                                          Text(item.notes[i].createdAt,
                                              style: AppTheme.mono(context,
                                                  fontSize: 10)),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      Text(item.notes[i].note,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: item.status == DocumentStatus.underReview
            ? Container(
                decoration: BoxDecoration(
                  color: AppColors.rail(context),
                  border:
                      Border(top: BorderSide(color: AppColors.border(context))),
                ),
                padding: EdgeInsets.fromLTRB(
                    12, 10, 12, MediaQuery.of(context).padding.bottom + 10),
                child: Row(
                  children: [
                    if (item.canApproveFinal) ...[
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.emeraldDark,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                          ),
                          onPressed: () => _decide('approve'),
                          child: Text('decision_approve'.tr,
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.amberButton,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                        ),
                        onPressed: () => _decide('request_revisions'),
                        child: Text('decision_revisions'.tr,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.redButton,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                        ),
                        onPressed: () => _decide('reject'),
                        child: Text('decision_reject'.tr,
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
}
