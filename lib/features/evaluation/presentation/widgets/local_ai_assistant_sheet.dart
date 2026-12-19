import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../controllers/evaluation_controller.dart';

class LocalAiAssistantSheet extends StatefulWidget {
  final String evaluationId;
  const LocalAiAssistantSheet({super.key, required this.evaluationId});

  static Future<void> show(BuildContext context, String evaluationId) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => FractionallySizedBox(
          heightFactor: 0.85,
          child: LocalAiAssistantSheet(evaluationId: evaluationId),
        ),
      );

  @override
  State<LocalAiAssistantSheet> createState() => _LocalAiAssistantSheetState();
}

class _LocalAiAssistantSheetState extends State<LocalAiAssistantSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _evalCtrl = Get.find<EvaluationController>();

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
    return Column(
      children: [
        // Sheet Header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 12),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome_outlined,
                  size: 18, color: AppColors.primarySoft),
              const SizedBox(width: 9),
              Expanded(
                child: Text('ai_sheet_title'.tr,
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded, size: 18),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),
        const Divider(),
        // Mandatory Advisory Disclaimer
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppColors.amberTint(context),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: AppColors.amberBorder(context)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.shield_outlined,
                    size: 16, color: AppColors.amber),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'ai_disclaimer'.tr,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.amber),
                  ),
                ),
              ],
            ),
          ),
        ),
        TabBar(
          controller: _tabCtrl,
          indicatorColor: AppColors.primary,
          indicatorWeight: 2,
          labelColor: AppColors.textPrimary(context),
          unselectedLabelColor: AppColors.textMuted(context),
          dividerColor: AppColors.border(context),
          labelStyle: Theme.of(context).textTheme.titleSmall,
          tabs: [
            Tab(height: 40, text: 'ai_tab_similarity'.tr),
            Tab(height: 40, text: 'ai_tab_summary'.tr),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabCtrl,
            children: [
              _buildSimilarity(context),
              _buildSummary(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSimilarity(BuildContext context) {
    return Obx(() {
      if (_evalCtrl.isRunningSimilarity.value) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(height: 12),
              Text('ai_processing'.tr,
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        );
      }

      final matches = _evalCtrl.similarityMatches;
      return ListView(
        padding: const EdgeInsets.all(14),
        children: [
          MithaqButton(
            label: matches.isEmpty ? 'run_similarity'.tr : 'rerun_similarity'.tr,
            icon: Icons.hub_outlined,
            onPressed: () => _evalCtrl.runSimilarityCheck(widget.evaluationId),
          ),
          if (matches.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('similarity_matches'.tr,
                style: Theme.of(context).textTheme.labelSmall),
            const SizedBox(height: 8),
            MithaqPanel(
              child: Column(
                children: [
                  for (int i = 0; i < matches.length; i++) ...[
                    if (i > 0) const Divider(),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(matches[i].documentTitle,
                                    style:
                                        Theme.of(context).textTheme.titleSmall),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${(matches[i].similarityScore * 100).round()}%',
                                style: AppTheme.mono(
                                  context,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: matches[i].similarityScore >= 0.6
                                      ? AppColors.amber
                                      : AppColors.primarySoft,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text('${matches[i].unitName} · ${matches[i].year}',
                              style: Theme.of(context).textTheme.labelSmall),
                          const SizedBox(height: 9),
                          // Exact 4px violet hairline progress bar from Mithaq Web
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: matches[i].similarityScore,
                              minHeight: 4,
                              backgroundColor: AppColors.border(context),
                              color: matches[i].similarityScore >= 0.6
                                  ? AppColors.amber
                                  : AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 9),
                          ...matches[i].overlappingThemes.map(
                                (t) => Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text('· $t',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall),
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
        ],
      );
    });
  }

  Widget _buildSummary(BuildContext context) {
    return Obx(() {
      if (_evalCtrl.isRunningSummary.value) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(height: 12),
              Text('ai_processing'.tr,
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        );
      }

      final s = _evalCtrl.summaryResult.value;
      return ListView(
        padding: const EdgeInsets.all(14),
        children: [
          MithaqButton(
            label: s == null ? 'generate_summary'.tr : 'regenerate_summary'.tr,
            icon: Icons.summarize_outlined,
            onPressed: () =>
                _evalCtrl.runSummaryGeneration(widget.evaluationId),
          ),
          if (s != null) ...[
            const SizedBox(height: 14),
            MithaqPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SummaryRow('summary_main_idea'.tr, s.mainIdea),
                  const Divider(),
                  _SummaryRow('summary_objectives'.tr, s.objectives),
                  const Divider(),
                  _SummaryRow('summary_methodology'.tr, s.methodology),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('summary_takeaways'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.primarySoft)),
                        const SizedBox(height: 6),
                        ...s.keyTakeaways.map(
                          (k) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text('· $k',
                                style: Theme.of(context).textTheme.bodyMedium),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      );
    });
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String text;
  const _SummaryRow(this.label, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.primarySoft)),
          const SizedBox(height: 4),
          Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
