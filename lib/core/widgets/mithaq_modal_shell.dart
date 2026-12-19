import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Exact Mithaq Minimalist Modal anatomy extracted from Figma:
/// - #111114 surface, 10px radius, 1px #2B2B33 border
/// - Clean top header with title + close 'X' + 1px divider
/// - Optional tinted callout strip (#17140F amber / #161012 red / #0E1B16 emerald)
/// - Dedicated #0C0C0F footer action strip with 1px top divider
class MithaqModalShell extends StatelessWidget {
  final String title;
  final Widget body;
  final Widget footer;

  const MithaqModalShell({
    super.key,
    required this.title,
    required this.body,
    required this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 10, 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(title,
                        style: Theme.of(context).textTheme.titleMedium),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, size: 18),
                    visualDensity: VisualDensity.compact,
                    color: AppColors.textMuted(context),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: body,
              ),
            ),
            const Divider(),
            // Footer bar
            Container(
              color: AppColors.rail(context),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: footer,
            ),
          ],
        ),
      ),
    );
  }
}
