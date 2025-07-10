
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class PlaylistController extends GetxController {

  Future<void> goToSong() async {
    await Get.toNamed<dynamic>(AppRoutes.song_screen);
  }
}