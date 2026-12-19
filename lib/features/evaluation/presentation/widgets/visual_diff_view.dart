import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../domain/entities/evaluation_entities.dart';

/// Code/Document Diff viewer with monospace line numbers & subtle emerald/red strips
class VisualDiffView extends StatelessWidget {
  final String currentVersion;
  final String previousVersion;
  final List<DiffLineEntity> lines;

  const VisualDiffView({
    super.key,
    required this.currentVersion,
    required this.previousVersion,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    if (lines.isEmpty) {
      return EmptyStateWidget(
        icon: Icons.difference_outlined,
        title: 'no_results'.tr,
        subtitle: previousVersion.isEmpty
            ? 'هذا هو الإصدار الأول للمستند — لا توجد نسخ سابقة للمقارنة.'
            : null,
      );
    }

    final addedCount = lines.where((l) => l.type == 'added').length;
    final removedCount = lines.where((l) => l.type == 'removed').length;

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        MithaqPanel(
          child: Column(
            children: [
              // Diff Header Bar
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: AppColors.rail(context),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(7)),
                ),
                child: Row(
                  children: [
                    Text('$previousVersion  →  $currentVersion',
                        style: AppTheme.mono(context,
                            fontSize: 11.5,
                            color: AppColors.textPrimary(context))),
                    const Spacer(),
                    Text('+$addedCount',
                        style: AppTheme.mono(context,
                            fontSize: 11.5,
                            color: AppColors.emerald,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(width: 8),
                    Text('-$removedCount',
                        style: AppTheme.mono(context,
                            fontSize: 11.5,
                            color: AppColors.red,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              const Divider(),
              for (int i = 0; i < lines.length; i++) ...[
                if (i > 0) const Divider(),
                _DiffLineRow(line: lines[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _DiffLineRow extends StatelessWidget {
  final DiffLineEntity line;
  const _DiffLineRow({required this.line});

  @override
  Widget build(BuildContext context) {
    final isAdded = line.type == 'added';
    final isRemoved = line.type == 'removed';

    final bg = isAdded
        ? AppColors.emeraldTint(context)
        : isRemoved
            ? AppColors.redTint(context)
            : Colors.transparent;
    final bar = isAdded
        ? AppColors.emerald
        : isRemoved
            ? AppColors.red
            : Colors.transparent;
    final prefix = isAdded ? '+' : (isRemoved ? '-' : ' ');

    return Container(
      color: bg,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 3, color: bar),
            Container(
              width: 38,
              alignment: Alignment.topCenter,
              padding: const EdgeInsets.only(top: 11),
              child: Text(
                line.lineNo.toString().padLeft(2, '0'),
                style: AppTheme.mono(context, fontSize: 10.5),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                prefix,
                style: AppTheme.mono(
                  context,
                  fontSize: 12,
                  color: isAdded
                      ? AppColors.emerald
                      : isRemoved
                          ? AppColors.red
                          : AppColors.textMuted(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 10, 12, 10),
                child: Text(
                  line.text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isAdded
                            ? AppColors.emerald
                            : isRemoved
                                ? AppColors.red
                                : AppColors.textPrimary(context),
                        decoration:
                            isRemoved ? TextDecoration.lineThrough : null,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
