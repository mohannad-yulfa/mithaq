import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_modal_shell.dart';
import '../../../../core/widgets/mithaq_text_field.dart';
import '../../../documents/presentation/controllers/document_controller.dart';

class JoinCodeModal extends StatefulWidget {
  const JoinCodeModal({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const JoinCodeModal());

  @override
  State<JoinCodeModal> createState() => _JoinCodeModalState();
}

class _JoinCodeModalState extends State<JoinCodeModal> {
  final _formKey = GlobalKey<FormState>();
  final _codeCtrl = TextEditingController();
  final _docCtrl = Get.find<DocumentController>();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final ok = await _docCtrl.joinWithCode(_codeCtrl.text.trim());
      if (ok && mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MithaqModalShell(
      title: 'join_code_title'.tr,
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('join_code_subtitle'.tr,
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 14),
            MithaqTextField(
              label: 'invitation_code_label'.tr,
              hint: 'join_code_hint'.tr,
              controller: _codeCtrl,
              validator: Validators.requiredField,
            ),
          ],
        ),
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
              label: 'join_btn'.tr,
              isLoading: _docCtrl.isSubmitting.value,
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}
