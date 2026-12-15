import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/secure_storage_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_local_data_storage.g.dart';

class AuthLocalDataStorage {
  final FlutterSecureStorage _storageSecure;

  AuthLocalDataStorage(this._storageSecure);

  static const String _tokenKey = 'Authorization';

  Future<void> saveToken(String token) async {
    await _storageSecure.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storageSecure.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _storageSecure.delete(key: _tokenKey);
  }
}

@riverpod
AuthLocalDataStorage authLocalDataStorage(AuthLocalDataStorageRef ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthLocalDataStorage(secureStorage);
}
