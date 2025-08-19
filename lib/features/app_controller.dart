import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:musium/core/database/local_storage.dart';
import 'package:musium/core/dio/dio.dart';
import 'package:musium/core/services/storage_service.dart';
import 'package:musium/core/utils/constants.dart';
import 'package:musium/core/utils/logger_util.dart';
import 'package:musium/features/login/repository/user_private_repository.dart';

import '../core/common_layouts/common_dialog.dart';

class AppBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.put<AppController>(AppController()),
      Bind.lazyPut(LocalStorageImpl.new, fenix: true),
      Bind.lazyPut(() => ApiClient(Dio(), Get.find()), fenix: true),
    ];
  }
}

class AppController extends GetxController {
  final UserPrivateRepo _userPrivateRepo = UserPrivateRepo();
  final LocalStorageImpl _localStorageImpl = LocalStorageImpl();
  final StorageService secureStorage = StorageService();
  String expiredTime = '';
  StreamSubscription<List<ConnectivityResult>>? subscription;

  @override
  Future<void> onInit() async {
    super.onInit();
    subscription =
        Connectivity().onConnectivityChanged.listen(_listenConnectivity);

  }



  Future<void> clearStorageOnReinstall() async {
    if (await checkFirstInstall()) {
      logger.d('---- First Install ----');
      await secureStorage.deleteAllData();
      await _localStorageImpl.save(LocalStorageKey.FIRST_INSTALL, false);
    }
  }

  Future<bool> checkFirstInstall() async {
    final firstInstall =
        await _localStorageImpl.get<bool?>(LocalStorageKey.FIRST_INSTALL) ?? true;

    return firstInstall;
  }

  Future<String> setExpired() async {
    await _userPrivateRepo
        .getExpiredTime()
        .then((value) => expiredTime = value ?? DateTime.now().toString());

    logger.d('${await _userPrivateRepo.getExpiredTime()}');

    return expiredTime;
  }

  Future<bool> checkExpired() async {
    await setExpired();

    return DateTime.parse(expiredTime).isBefore(DateTime.now());
  }

  void _listenConnectivity(List<ConnectivityResult> result) {
    logger.w('State Connect Network: $result');
    if (result.every((element) => element == ConnectivityResult.none)) {
      CommonDialog.show('Kết nối không ổn định.\nVui lòng kiểm tra internet.');
    }
  }

  @override
  void onClose() {
    subscription?.cancel();
    super.onClose();
  }
}
