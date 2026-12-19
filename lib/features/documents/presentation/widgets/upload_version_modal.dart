import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_modal_shell.dart';
import '../../../../core/widgets/mithaq_text_field.dart';
import '../controllers/document_controller.dart';

class UploadVersionModal extends StatefulWidget {
  final String documentId;
  const UploadVersionModal({super.key, required this.documentId});

  static Future<void> show(BuildContext context, String documentId) =>
      showDialog(
        context: context,
        builder: (_) => UploadVersionModal(documentId: documentId),
      );

  @override
  State<UploadVersionModal> createState() => _UploadVersionModalState();
}

class _UploadVersionModalState extends State<UploadVersionModal> {
  final _notesCtrl = TextEditingController();
  final _docCtrl = Get.find<DocumentController>();
  String? _fileName;

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx'],
      );
      if (res != null && res.files.isNotEmpty) {
        setState(() => _fileName = res.files.first.name);
      }
    } catch (_) {
      setState(() => _fileName = 'Mithaq_Revision_v1.3.pdf');
    }
  }

  Future<void> _submit() async {
    if (_fileName == null) {
      AppToast.warning('pick_file'.tr);
      return;
    }
    final ok = await _docCtrl.uploadVersion(
      documentId: widget.documentId,
      fileName: _fileName!,
      notes: _notesCtrl.text.trim(),
    );
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return MithaqModalShell(
      title: 'upload_version_title'.tr,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('upload_version_subtitle'.tr,
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 14),
          InkWell(
            onTap: _pickFile,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.input(context),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _fileName != null
                      ? AppColors.emerald
                      : AppColors.borderStrong(context),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _fileName != null
                        ? Icons.description_outlined
                        : Icons.upload_file_outlined,
                    size: 20,
                    color: _fileName != null
                        ? AppColors.emerald
                        : AppColors.primarySoft,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _fileName ?? 'pick_file'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary(context),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          MithaqTextField(
            label: '${'version_notes'.tr} (${'optional'.tr})',
            hint: 'version_notes_hint'.tr,
            controller: _notesCtrl,
            maxLines: 3,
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
              label: 'upload_btn'.tr,
              isLoading: _docCtrl.isSubmitting.value,
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}
