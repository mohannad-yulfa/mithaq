import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repo;
  LoginUseCase(this._repo);
  Future<Either<ApiException, UserEntity>> call({
    required String email,
    required String password,
  }) =>
      _repo.login(email: email, password: password);
}

class ActivateAccountUseCase {
  final AuthRepository _repo;
  ActivateAccountUseCase(this._repo);
  Future<Either<ApiException, UserEntity>> call({
    required String invitationToken,
    required String password,
    required String passwordConfirmation,
  }) =>
      _repo.activateInvitedAccount(
        invitationToken: invitationToken,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
}

class ForgotPasswordUseCase {
  final AuthRepository _repo;
  ForgotPasswordUseCase(this._repo);
  Future<Either<ApiException, Unit>> call({required String email}) =>
      _repo.forgotPassword(email: email);
}

class ResetPasswordUseCase {
  final AuthRepository _repo;
  ResetPasswordUseCase(this._repo);
  Future<Either<ApiException, Unit>> call({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  }) =>
      _repo.resetPassword(
        email: email,
        token: token,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
}

class LogoutUseCase {
  final AuthRepository _repo;
  LogoutUseCase(this._repo);
  Future<Either<ApiException, Unit>> call() => _repo.logout();
}
