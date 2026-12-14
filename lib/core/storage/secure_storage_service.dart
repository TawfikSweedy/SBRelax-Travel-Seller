import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class ISecureStorageService {
  Future<String?> readSecureData(String key);
  Future<void> writeSecureData(String key, String value);
  Future<void> deleteSecureData(String key);
  Future<void> deleteAllSecureData();
}

class SecureStorageServiceImpl implements ISecureStorageService {
  SecureStorageServiceImpl({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readSecureData(String key) => _storage.read(key: key);

  @override
  Future<void> writeSecureData(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> deleteSecureData(String key) => _storage.delete(key: key);

  @override
  Future<void> deleteAllSecureData() => _storage.deleteAll();
}
