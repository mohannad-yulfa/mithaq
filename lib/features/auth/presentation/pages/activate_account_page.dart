import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_text_field.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_scaffold.dart';

class ActivateAccountPage extends StatefulWidget {
  const ActivateAccountPage({super.key});

  @override
  State<ActivateAccountPage> createState() => _ActivateAccountPageState();
}

class _ActivateAccountPageState extends State<ActivateAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final _tokenCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _authCtrl = Get.find<AuthController>();

  @override
  void dispose() {
    _tokenCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _authCtrl.activateAccount(
        token: _tokenCtrl.text.trim(),
        password: _passCtrl.text,
        confirmPassword: _confirmCtrl.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      showBack: true,
      title: 'activate_title'.tr,
      subtitle: 'activate_subtitle'.tr,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MithaqTextField(
              label: 'invitation_code_label'.tr,
              hint: 'invitation_code_hint'.tr,
              controller: _tokenCtrl,
              validator: Validators.requiredField,
            ),
            const SizedBox(height: 14),
            MithaqTextField(
              label: 'new_password_label'.tr,
              hint: 'password_hint'.tr,
              controller: _passCtrl,
              validator: Validators.password,
              isPassword: true,
            ),
            const SizedBox(height: 14),
            MithaqTextField(
              label: 'confirm_password_label'.tr,
              hint: 'password_hint'.tr,
              controller: _confirmCtrl,
              validator: (v) => Validators.confirmPassword(v, _passCtrl.text),
              isPassword: true,
            ),
            const SizedBox(height: 20),
            Obx(
              () => MithaqButton(
                label: 'activate_btn'.tr,
                backgroundColor: AppColors.primaryAuth,
                isLoading: _authCtrl.isLoading.value,
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
