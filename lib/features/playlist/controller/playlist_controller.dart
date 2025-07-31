
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/playlist/entity/song_model.dart';

class PlaylistController extends GetxController {

  TextEditingController searchController = TextEditingController();
  RxList<SongModel> _queue = <SongModel>[].obs;
  RxList<SongModel> _playlist = <SongModel>[].obs;
  List<SongModel> get dataPlayListToShow => _playlist;
  List<SongModel> get dataQueueToShow => _queue;
  @override
  void onInit() {
    super.onInit();
    _queue.value = List<SongModel>.generate(3, (int index) => SongModel(name: 'Beguille $index', id: index.toString()),);
    _playlist.value = List<SongModel>.generate(6, (int index) => SongModel(name: 'Coffe $index', id: index.toString()),);
  }

  Future<void> goToSong() async {
    await Get.toNamed<dynamic>(AppRoutes.song_screen);
  }

  Future<void> goToMenu() async {
    await Get.toNamed<dynamic>(AppRoutes.menu_screen);
  }

  Future<void> goToSleepTimer() async {
    await Get.toNamed<dynamic>(AppRoutes.sleep_timer_screen);
  }

  Future<void> goToPlayList() async {
    await Get.toNamed<dynamic>(AppRoutes.playlist_screen);
  }

  Future<void> goToAddToPlayList() async {
    await Get.toNamed<dynamic>(AppRoutes.add_to_playlist_screen);
  }

  Future<void> goToQueue() async {
    await Get.toNamed<dynamic>(AppRoutes.queue_screen);
  }

  Future<void> goToCreateNewPlayList() async {
    await Get.toNamed<dynamic>(AppRoutes.create_new_playlist_screen);
  }

  void selectInQueue(int index) {
    List<SongModel> _tempList = [];
    _tempList = _queue.map((e) {
      if (e.id == dataQueueToShow[index].id) {

        return e.copyWith(isSelected: true);
      }

      return e.copyWith(isSelected: false);
    }).toList();
    dataQueueToShow
      ..clear()
      ..addAll(_tempList);
  }

  void selectInPlaylist(int index) {
    List<SongModel> _tempList = [];
    _tempList = _playlist.map((e) {
      if (e.id == dataPlayListToShow[index].id) {

        return e.copyWith(isSelected: true);
      }

      return e.copyWith(isSelected: false);
    }).toList();
    dataPlayListToShow
      ..clear()
      ..addAll(_tempList);
  }
}