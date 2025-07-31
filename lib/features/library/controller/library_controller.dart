import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class LibraryController extends GetxController {

  var currentIndex = 0.obs;
  var isFollowed = false.obs;

  void onSelected(int index) {
    currentIndex.value = index;
  }

  void onFollowed() {
    isFollowed.value = !isFollowed.value;
  }

  Future<void> goToPlayList() async {
    await Get.toNamed<dynamic>(AppRoutes.playlist_screen);
  }

  Future<void> goToArtist() async {
    await Get.toNamed<dynamic>(AppRoutes.artist_screen);
  }

  Future<void> goToPYourLiked() async {
    await Get.toNamed<dynamic>(AppRoutes.your_liked_screen);
  }

  Future<void> goToSearch() async {
    await Get.toNamed<dynamic>(AppRoutes.search_screen);
  }
}