import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final TokenStorage _storage;

  AuthRepositoryImpl(this._remote, this._storage);

  @override
  Future<Either<ApiException, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final (token, user) = await _remote.login(email: email, password: password);
      await _storage.saveToken(token);
      return Right(user);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, UserEntity>> activateInvitedAccount({
    required String invitationToken,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final (token, user) = await _remote.activateInvitedAccount(
        invitationToken: invitationToken,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      await _storage.saveToken(token);
      return Right(user);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> forgotPassword({required String email}) async {
    try {
      await _remote.forgotPassword(email: email);
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> resetPassword({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      await _remote.resetPassword(
        email: email,
        token: token,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> logout() async {
    await _remote.logout();
    await _storage.clearToken();
    return const Right(unit);
  }

  @override
  Future<bool> hasActiveSession() async {
    final token = await _storage.getToken();
    return token != null && token.isNotEmpty;
  }
}
