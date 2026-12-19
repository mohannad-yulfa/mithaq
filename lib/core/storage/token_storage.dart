import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class TokenStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async =>
      _storage.write(key: AppConstants.tokenKey, value: token);

  Future<String?> getToken() async =>
      _storage.read(key: AppConstants.tokenKey);

  Future<void> clearToken() async =>
      _storage.delete(key: AppConstants.tokenKey);
}
