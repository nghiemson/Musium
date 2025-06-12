import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get_utils/src/platform/platform_io.dart';

import 'package:musium/core/common_layouts/common_dialog.dart';
import 'package:musium/core/database/local_storage.dart';
import 'package:musium/core/services/storage_service.dart';

import 'package:musium/core/utils/constants.dart';
import 'package:musium/features/login/entity/user_info_model.dart';

class UserPrivateRepo {
  final StorageService _secureStorage = StorageService();
  final LocalStorageImpl localStorageImpl = LocalStorageImpl();

  Future<String?> getUsername({
    String key = KeysSecure.BOX_USERNAME,
  }) async {
    final String? value = await _secureStorage.readData(key: key);

    return value != null || (value ?? '').isNotEmpty ? value : null;
  }

  Future<bool> saveUsername(
    String username, {
    String key = KeysSecure.BOX_USERNAME,
  }) async {
    await _secureStorage.saveData(key: key, value: username);
    final String? savedUsername = await getUsername();

    return savedUsername == username;
  }

  Future<String?> getExpiredTime({
    String key = KeysSecure.EXPIRED_TIME,
  }) async {
    final String? value = await _secureStorage.readData(key: key);

    return value != null || (value ?? '').isNotEmpty ? value : null;
  }

  Future<bool> saveExpiredTime(
    String expiredTime, {
    String key = KeysSecure.EXPIRED_TIME,
  }) async {
    await _secureStorage.saveData(key: key, value: expiredTime);
    final String? savedExpiredTime = await getExpiredTime();

    return savedExpiredTime == expiredTime;
  }

  Future<String> getBiometricAccountKey() async {
    return await _secureStorage.readData(key: KeysSecure.CURRENT_USER) ??
        '';
  }

  Future<void> saveBiometricAccountKey(String data) async {
    await _secureStorage.saveData(
      key: KeysSecure.CURRENT_USER,
      value: data,
    );
  }

  Future<void> saveInfoAndLogout() async {
    final String userName = await getUsername() ?? '';
    final String keyLogin = await getBiometricAccountKey();
    final UserInfoModel? userInfoData = await getUserInfo();
    await _secureStorage.deleteAllData();
    await saveUsername(userName);
    await saveBiometricAccountKey(keyLogin);
    if (userInfoData != null) {
      await saveUserInfo(userInfoData);
    }
  }

  Future<void> saveUserInfo(UserInfoModel userInfo) async {
    await localStorageImpl.save(
      LocalStorageKey.USER_INFO_DATA,
      jsonEncode(userInfo.toJson()),
    );
  }

  Future<UserInfoModel?> getUserInfo() async {
    final String? res = await localStorageImpl.get(LocalStorageKey.USER_INFO_DATA);
    if (res != null) {
      final UserInfoModel? userData = UserInfoModel.fromJson(json.decode(res));

      return userData;
    }

    return null;
  }

  Future<void> saveDeviceInfo(Map<dynamic, dynamic> deviceInfo) async {
    await localStorageImpl.save(
      LocalStorageKey.DEVICE_INFO,
      jsonEncode(deviceInfo),
    );
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    final result =
        await localStorageImpl.get<dynamic>(LocalStorageKey.DEVICE_INFO) ?? '{}';

    return json.decode(result);
  }
}
