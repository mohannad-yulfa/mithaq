import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<ApiException, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<ApiException, UserEntity>> activateInvitedAccount({
    required String invitationToken,
    required String password,
    required String passwordConfirmation,
  });
  Future<Either<ApiException, Unit>> forgotPassword({required String email});
  Future<Either<ApiException, Unit>> resetPassword({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  });
  Future<Either<ApiException, Unit>> logout();
  Future<bool> hasActiveSession();
}
