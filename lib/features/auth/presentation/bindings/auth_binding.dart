import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(Get.find<ApiClient>(), useMockMode: true),
      fenix: true,
    );
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(Get.find(), Get.find<TokenStorage>()),
      fenix: true,
    );
    if (!Get.isRegistered<AuthController>()) {
      Get.put<AuthController>(
        AuthController(
          loginUseCase: LoginUseCase(Get.find()),
          activateAccountUseCase: ActivateAccountUseCase(Get.find()),
          forgotPasswordUseCase: ForgotPasswordUseCase(Get.find()),
          resetPasswordUseCase: ResetPasswordUseCase(Get.find()),
          logoutUseCase: LogoutUseCase(Get.find()),
          authRepository: Get.find(),
        ),
        permanent: true,
      );
    }
  }
}
