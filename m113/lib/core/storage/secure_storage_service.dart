import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageKeys {
  static const String token = 'auth_token';
  static const String userId = 'user_id';
}

class SecureStorageService {
  SecureStorageService()
      : _storage = const FlutterSecureStorage(
          aOptions: AndroidOptions(encryptedSharedPreferences: true),
        );

  final FlutterSecureStorage _storage;

  Future<void> writeToken(String token) async {
    await _storage.write(key: SecureStorageKeys.token, value: token);
  }

  Future<String?> readToken() {
    return _storage.read(key: SecureStorageKeys.token);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: SecureStorageKeys.token);
  }

  Future<void> writeUserId(int userId) async {
    await _storage.write(key: SecureStorageKeys.userId, value: '$userId');
  }

  Future<int?> readUserId() async {
    final value = await _storage.read(key: SecureStorageKeys.userId);
    if (value == null) {
      return null;
    }
    return int.tryParse(value);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }
}

