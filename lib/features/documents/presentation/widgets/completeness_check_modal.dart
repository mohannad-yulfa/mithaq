import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_dialogs.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_modal_shell.dart';
import '../../domain/entities/document_entities.dart';
import '../controllers/document_controller.dart';

class CompletenessCheckModal extends StatelessWidget {
  final DocumentEntity document;
  const CompletenessCheckModal({super.key, required this.document});

  static Future<void> show(BuildContext context, DocumentEntity doc) =>
      showDialog(
        context: context,
        builder: (_) => CompletenessCheckModal(document: doc),
      );

  @override
  Widget build(BuildContext context) {
    final docCtrl = Get.find<DocumentController>();
    final allDone = document.sections.every((s) => s.isCompleted);

    return MithaqModalShell(
      title: 'completeness_title'.tr,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppColors.amberTint(context),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: AppColors.amberBorder(context)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded,
                    size: 16, color: AppColors.amber),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'completeness_disclaimer'.tr,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.amber),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: AppColors.input(context),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Column(
              children: [
                for (int i = 0; i < document.sections.length; i++) ...[
                  if (i > 0) const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          document.sections[i].isCompleted
                              ? Icons.check_circle_outline_rounded
                              : Icons.error_outline_rounded,
                          size: 16,
                          color: document.sections[i].isCompleted
                              ? AppColors.emerald
                              : AppColors.amber,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            document.sections[i].title,
                            style: Theme.of(context).textTheme.bodyMedium,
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
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('cancel'.tr),
          ),
          const SizedBox(width: 10),
          Obx(
            () => MithaqButton(
              fullWidth: false,
              label: 'submit_for_review'.tr,
              isLoading: docCtrl.isSubmitting.value,
              onPressed: allDone
                  ? () async {
                      final confirmed = await AppDialogs.showConfirmation(
                        context: context,
                        title: 'freeze_confirm_title'.tr,
                        body: 'freeze_confirm_body'.tr,
                        confirmLabel: 'confirm'.tr,
                        accentColor: AppColors.primary,
                      );
                      if (confirmed) {
                        final ok =
                            await docCtrl.submitDocumentForReview(document.id);
                        if (ok && context.mounted) Navigator.of(context).pop();
                      }
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
