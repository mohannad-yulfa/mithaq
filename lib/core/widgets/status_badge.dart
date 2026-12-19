import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

enum DocumentStatus {
  draft,
  underReview,
  changesRequested,
  approved,
  rejected,
}

/// Razor-sharp minimalist status pill matching Mithaq Web tables
class StatusBadge extends StatelessWidget {
  final DocumentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (dot, bg, border, label) = switch (status) {
      DocumentStatus.draft => (
          AppColors.neutral,
          AppColors.hover(context),
          AppColors.borderStrong(context),
          'status_draft'.tr,
        ),
      DocumentStatus.underReview => (
          AppColors.primarySoft,
          AppColors.primaryTint(context),
          AppColors.primary.withValues(alpha: 0.35),
          'status_under_review'.tr,
        ),
      DocumentStatus.changesRequested => (
          AppColors.amber,
          AppColors.amberTint(context),
          AppColors.amberBorder(context),
          'status_changes_requested'.tr,
        ),
      DocumentStatus.approved => (
          AppColors.emerald,
          AppColors.emeraldTint(context),
          AppColors.emeraldBorder(context),
          'status_approved'.tr,
        ),
      DocumentStatus.rejected => (
          AppColors.red,
          AppColors.redTint(context),
          AppColors.redBorder(context),
          'status_rejected'.tr,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5.5,
            height: 5.5,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: dot,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
