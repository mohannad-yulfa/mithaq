import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/mithaq_button.dart';
import '../../../../core/widgets/mithaq_text_field.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_scaffold.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'muhannad@aspu.edu.sy');
  final _passCtrl = TextEditingController(text: 'Mithaq@2026');
  final _authCtrl = Get.find<AuthController>();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _authCtrl.login(_emailCtrl.text.trim(), _passCtrl.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'login_title'.tr,
      subtitle: 'login_subtitle'.tr,
      footer: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('have_invitation'.tr,
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.activateAccount),
                child: Text(
                  'activate_account'.tr,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primarySoft,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'web_onboarding_note'.tr,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MithaqTextField(
              label: 'email_label'.tr,
              hint: 'email_hint'.tr,
              controller: _emailCtrl,
              validator: Validators.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 14),
            MithaqTextField(
              label: 'password_label'.tr,
              hint: 'password_hint'.tr,
              controller: _passCtrl,
              validator: Validators.password,
              isPassword: true,
              labelTrailing: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.forgotPassword),
                child: Text(
                  'forgot_password'.tr,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primarySoft,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => MithaqButton(
                label: 'login_btn'.tr,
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
