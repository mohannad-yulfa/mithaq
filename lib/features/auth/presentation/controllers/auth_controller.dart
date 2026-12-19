import 'package:get/get.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/app_toast.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';

class AuthController extends GetxController {
  final LoginUseCase loginUseCase;
  final ActivateAccountUseCase activateAccountUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final LogoutUseCase logoutUseCase;
  final AuthRepository authRepository;

  AuthController({
    required this.loginUseCase,
    required this.activateAccountUseCase,
    required this.forgotPasswordUseCase,
    required this.resetPasswordUseCase,
    required this.logoutUseCase,
    required this.authRepository,
  });

  final RxBool isLoading = false.obs;
  final Rx<UserEntity> currentUser = const UserEntity(
    id: 'u-101',
    fullName: 'مهند هشام الحجة',
    email: 'muhannad@aspu.edu.sy',
    role: 'evaluator',
    tenantId: 'tenant-aspu',
    tenantName: 'جامعة الشام الخاصة (ASPU)',
    unitName: 'كلية الهندسة المعلوماتية',
  ).obs;

  String resetEmail = '';

  String get currentRoleLabel => switch (currentUser.value.role) {
        'evaluator' => 'role_evaluator'.tr,
        'initiator' => 'role_initiator'.tr,
        _ => 'role_contributor'.tr,
      };

  void switchDemoRole(String role) =>
      currentUser.value = currentUser.value.copyWith(role: role);

  Future<void> checkSession() async {
    await Future.delayed(const Duration(milliseconds: 900));
    final active = await authRepository.hasActiveSession();
    Get.offAllNamed(active ? AppRoutes.home : AppRoutes.login);
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    final res = await loginUseCase(email: email, password: password);
    isLoading.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (user) {
        currentUser.value = user;
        AppToast.success('success_login'.tr);
        Get.offAllNamed(AppRoutes.home);
      },
    );
  }

  Future<void> activateAccount({
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    isLoading.value = true;
    final res = await activateAccountUseCase(
      invitationToken: token,
      password: password,
      passwordConfirmation: confirmPassword,
    );
    isLoading.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (user) {
        currentUser.value = user;
        AppToast.success('success_activate'.tr);
        Get.offAllNamed(AppRoutes.home);
      },
    );
  }

  Future<void> requestPasswordReset(String email) async {
    isLoading.value = true;
    resetEmail = email;
    final res = await forgotPasswordUseCase(email: email);
    isLoading.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (_) {
        AppToast.success('success_otp_sent'.tr);
        Get.toNamed(AppRoutes.resetPassword);
      },
    );
  }

  Future<void> submitPasswordReset({
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    isLoading.value = true;
    final res = await resetPasswordUseCase(
      email: resetEmail,
      token: token,
      password: password,
      passwordConfirmation: confirmPassword,
    );
    isLoading.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (_) {
        AppToast.success('success_reset'.tr);
        Get.offAllNamed(AppRoutes.login);
      },
    );
  }

  Future<void> logout() async {
    await logoutUseCase();
    Get.offAllNamed(AppRoutes.login);
  }
}
