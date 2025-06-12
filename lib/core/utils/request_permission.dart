import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

mixin RequestPermission {
  static Future<bool> requestStoragePermission() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (GetPlatform.isAndroid &&
        androidInfo.version.sdkInt == 33) {
      return true;
    }

    return request(Permission.storage);
  }

  static Future<bool> request(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      final result = await permission.request();
      if (result == PermissionStatus.granted) {
        return true;
      }
    }

    return false;
  }
}
