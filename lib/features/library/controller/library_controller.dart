import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class LibraryController extends GetxController {

  var currentIndex = 0.obs;

  void onSelected(int index) {
    currentIndex.value = index;
  }

  Future<void> goToPlayList() async {
    await Get.toNamed<dynamic>(AppRoutes.playlist_screen);
  }

  Future<void> goToSearch() async {
    await Get.toNamed<dynamic>(AppRoutes.search_screen);
  }
}