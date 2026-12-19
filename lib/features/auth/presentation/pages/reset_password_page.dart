import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_text_field.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_scaffold.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _otpCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _authCtrl = Get.find<AuthController>();

  @override
  void dispose() {
    _otpCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _authCtrl.submitPasswordReset(
        token: _otpCtrl.text.trim(),
        password: _passCtrl.text,
        confirmPassword: _confirmCtrl.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      showBack: true,
      title: 'reset_title'.tr,
      subtitle: 'reset_subtitle'.tr,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MithaqTextField(
              label: 'otp_label'.tr,
              hint: 'otp_hint'.tr,
              controller: _otpCtrl,
              validator: Validators.requiredField,
              keyboardType: TextInputType.number,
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
                label: 'reset_btn'.tr,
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
