import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  Future<void> saveData({required String key, required String value}) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException catch (_) {
      await _storage.deleteAll();
    }
  }

  Future<String?> readData({required String key}) async {
    try {
      return _storage.read(key: key);
    } on PlatformException catch (_) {
      await _storage.deleteAll();

      return null;
    }
  }

  Future<Map<String, String>> readAllData() async {
    return _storage.readAll();
  }

  Future<bool> containsData(String key) async {
    return _storage.containsKey(key: key);
  }

  Future<void> deleteData({required String key}) async {
    await _storage.delete(key: key);
  }

  Future<void> deleteAllData() async {
    await _storage.deleteAll();
  }
}
