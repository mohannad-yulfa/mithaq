import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/document_entities.dart';

/// Precision hairline table row matching Mithaq Web's Queue & Overview tables
class DocumentRowTile extends StatelessWidget {
  final DocumentEntity document;
  final VoidCallback onTap;

  const DocumentRowTile({
    super.key,
    required this.document,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${document.code} • ${document.currentVersion}',
                  style: AppTheme.mono(context, fontSize: 11),
                ),
                const Spacer(),
                StatusBadge(status: document.status),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              document.title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 3),
            Text(
              '${document.templateName}  ·  ${document.unitName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.subdirectory_arrow_left_rounded,
                    size: 13, color: AppColors.primarySoft),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    '${'next_action'.tr}: ${document.nextAction}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary(context),
                        ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  document.updatedAt.split(' ').first,
                  style: AppTheme.mono(context, fontSize: 10.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
