import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class SongController extends GetxController {

  Future<void> goToMenu() async {
    await Get.toNamed<dynamic>(AppRoutes.menu_screen);
  }

  Future<void> goToSleepTimer() async {
    await Get.toNamed<dynamic>(AppRoutes.sleep_timer_screen);
  }
}