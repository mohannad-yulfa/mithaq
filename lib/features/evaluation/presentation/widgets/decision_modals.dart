import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/mithaq_modal_shell.dart';
import '../../../../core/widgets/mithaq_text_field.dart';

/// Exact pixel-matched Decision Modals from Mithaq Figma:
/// - Request Action Required (#17140F tint + #D97706 CTA)
/// - Confirm Rejection (#161012 tint + #DC2626 CTA)
/// - Confirm Approval (#0E1B16 tint + #7C3AED / #10B981 CTA)
class DecisionModals {
  DecisionModals._();

  static Future<String?> showDecisionDialog({
    required BuildContext context,
    required String decision,
  }) async {
    final formKey = GlobalKey<FormState>();
    final ctrl = TextEditingController();

    final isApprove = decision == 'approve';
    final isRevisions = decision == 'request_revisions';

    final accentBtn = isApprove
        ? AppColors.emeraldDark
        : isRevisions
            ? AppColors.amberButton
            : AppColors.redButton;

    final accentText = isApprove
        ? AppColors.emerald
        : isRevisions
            ? AppColors.amber
            : AppColors.red;

    final calloutBg = isApprove
        ? AppColors.emeraldTint(context)
        : isRevisions
            ? AppColors.amberTint(context)
            : AppColors.redTint(context);

    final calloutBorder = isApprove
        ? AppColors.emeraldBorder(context)
        : isRevisions
            ? AppColors.amberBorder(context)
            : AppColors.redBorder(context);

    final title = isApprove
        ? 'approve_modal_title'.tr
        : isRevisions
            ? 'revisions_modal_title'.tr
            : 'reject_modal_title'.tr;

    final body = isApprove
        ? 'approve_modal_body'.tr
        : isRevisions
            ? 'revisions_modal_body'.tr
            : 'reject_modal_body'.tr;

    final hint = isApprove
        ? 'recommendation_hint'.tr
        : isRevisions
            ? 'revisions_notes_hint'.tr
            : 'reject_reason_hint'.tr;

    final confirmText = isApprove
        ? 'decision_approve'.tr
        : isRevisions
            ? 'decision_revisions'.tr
            : 'decision_reject'.tr;

    return showDialog<String>(
      context: context,
      builder: (ctx) => MithaqModalShell(
        title: title,
        body: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: calloutBg,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: calloutBorder),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isApprove
                          ? Icons.verified_outlined
                          : isRevisions
                              ? Icons.warning_amber_rounded
                              : Icons.block_rounded,
                      color: accentText,
                      size: 17,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        body,
                        style: Theme.of(ctx)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: accentText),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              MithaqTextField(
                label: isApprove ? 'optional'.tr : 'required'.tr,
                hint: hint,
                controller: ctrl,
                maxLines: 3,
                validator: isApprove ? null : Validators.requiredField,
              ),
            ],
          ),
        ),
        footer: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            OutlinedButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text('cancel'.tr),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: accentBtn),
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  Navigator.of(ctx).pop(ctrl.text.trim());
                }
              },
              child: Text(confirmText),
            ),
          ],
        ),
      ),
    );
  }
}
