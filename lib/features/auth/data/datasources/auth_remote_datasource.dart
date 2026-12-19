import 'package:dio/dio.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exceptions.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<(String token, UserModel user)> login({
    required String email,
    required String password,
  });
  Future<(String token, UserModel user)> activateInvitedAccount({
    required String invitationToken,
    required String password,
    required String passwordConfirmation,
  });
  Future<void> forgotPassword({required String email});
  Future<void> resetPassword({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  });
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;
  final bool useMockMode;

  AuthRemoteDataSourceImpl(this._apiClient, {this.useMockMode = true});

  @override
  Future<(String, UserModel)> login({
    required String email,
    required String password,
  }) async {
    if (useMockMode) {
      await Future.delayed(const Duration(milliseconds: 650));
      return (
        'mock_sanctum_token_mithaq',
        UserModel(
          id: 'u-101',
          fullName: 'مهند هشام الحجة',
          email: email,
          role: 'evaluator',
          tenantId: 'tenant-aspu',
          tenantName: 'جامعة الشام الخاصة (ASPU)',
          unitName: 'كلية الهندسة المعلوماتية',
        ),
      );
    }
    try {
      final res = await _apiClient.dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );
      return (
        res.data['token'] as String,
        UserModel.fromJson(res.data['user']),
      );
    } on DioException catch (e) {
      throw ApiException(
        e.response?.data?['message'] ?? 'Authentication failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<(String, UserModel)> activateInvitedAccount({
    required String invitationToken,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (useMockMode) {
      await Future.delayed(const Duration(milliseconds: 650));
      return (
        'mock_sanctum_token_invited',
        const UserModel(
          id: 'u-102',
          fullName: 'بلال وائل عناية',
          email: 'bilal@aspu.edu.sy',
          role: 'contributor',
          tenantId: 'tenant-aspu',
          tenantName: 'جامعة الشام الخاصة (ASPU)',
          unitName: 'كلية الهندسة المعلوماتية',
        ),
      );
    }
    try {
      final res = await _apiClient.dio.post(
        ApiEndpoints.activateAccount,
        data: {
          'token': invitationToken,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      return (
        res.data['token'] as String,
        UserModel.fromJson(res.data['user']),
      );
    } on DioException catch (e) {
      throw ApiException(
        e.response?.data?['message'] ?? 'Activation failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    if (useMockMode) {
      await Future.delayed(const Duration(milliseconds: 550));
      return;
    }
    try {
      await _apiClient.dio.post(ApiEndpoints.forgotPassword, data: {'email': email});
    } on DioException catch (e) {
      throw ApiException(e.response?.data?['message'] ?? 'Request failed');
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (useMockMode) {
      await Future.delayed(const Duration(milliseconds: 550));
      return;
    }
    try {
      await _apiClient.dio.post(
        ApiEndpoints.resetPassword,
        data: {
          'email': email,
          'token': token,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
    } on DioException catch (e) {
      throw ApiException(e.response?.data?['message'] ?? 'Reset failed');
    }
  }

  @override
  Future<void> logout() async {
    if (useMockMode) return;
    try {
      await _apiClient.dio.post(ApiEndpoints.logout);
    } on DioException {}
  }
}
