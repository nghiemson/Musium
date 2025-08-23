
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/playlist/entity/playlist_model.dart';
import 'package:musium/features/playlist/entity/tracks_response.dart';
import 'package:musium/features/playlist/repository/playlist_repository.dart';

class PlaylistController extends GetxController {
  PlaylistRepository _repository = PlaylistRepository(Get.find());
  TextEditingController searchController = TextEditingController();
  RxList<Track> _queue = <Track>[].obs;
  RxList<PlaylistModel> _playlist = <PlaylistModel>[].obs;
  RxList<TrackItem> tracks = <TrackItem>[].obs;
  List<PlaylistModel> get dataPlayListToShow => _playlist;
  List<Track> get dataQueueToShow => _queue;
  final PlaylistModel? playlistData = Get.arguments;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasNext = false.obs;
  final errorMessage = RxnString();
  final loadMoreError = RxnString();
  int _page = 1;
  final int _limit = 10;
  final scrollController = ScrollController();
  Track? selectedSong;


  @override
  void onInit() {
    super.onInit();
    getTracksByPlaylistFirstPage();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        getTracksByPlaylistNextPage();
      }
    });
    _queue.value = List<Track>.generate(3, (int index) => Track(name: 'Beguille $index', id: index.toString()),);
  }

  Future<void> goToSong({Track? track}) async {
    selectedSong = track;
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
    List<Track> _tempList = [];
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
    List<PlaylistModel> _tempList = [];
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

  Future<void> getTracksByPlaylistFirstPage() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      _page = 1;
      final response = await _repository.getTracks({
        // 'search': searchController.text,
        'limit': _limit,
        'page': _page,
      }, playlistData != null ?'playlist/${playlistData?.id}' : null);
      if (response != null) {
        tracks.assignAll(response.data?.tracks?.toList() ?? []);
        hasNext.value = response.data?.pagination?.has_next ?? false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getTracksByPlaylistNextPage() async {
    if (!hasNext.value || isLoadingMore.value) return;
    isLoadingMore.value = true;
    loadMoreError.value = null;
    try {
      _page += 1;
      final pageData = await _repository.getTracks(
          {
            'limit': _limit,
            'page': _page,
          }, playlistData != null ?'playlist/${playlistData?.id}' : null);
      tracks.addAll(pageData?.data?.tracks ?? []);
      hasNext.value = pageData?.data?.pagination?.has_next ?? false;
    } catch (e) {
      _page -= 1;
      loadMoreError.value = e.toString();
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> refreshAll() => getTracksByPlaylistFirstPage();

  String formatDuration(int milliseconds) {
    final totalSeconds = milliseconds ~/ 1000;
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
