import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/explore/view/explore_page.dart';
import 'package:musium/features/home/repository/home_repository.dart';
import 'package:musium/features/home/view/home_screen.dart';
import 'package:musium/features/library/view/library_page.dart';
import 'package:musium/features/login/repository/user_private_repository.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/features/playlist/entity/tracks_response.dart';

class HomeController extends GetxController with GetTickerProviderStateMixin {

  HomeRepository _repository = HomeRepository(Get.find());
  UserPrivateRepo userPrivateRepo = UserPrivateRepo();
  RxString userName = ''.obs;
  ScrollController scrollController = ScrollController();
  final _currentPrimaryIndex = 0.obs;
  int get currentPrimaryIndex => _currentPrimaryIndex.value;
  late TabController primaryTabController;
  final _primaryIndex = 0.obs;

  int get primaryIndex => _primaryIndex.value;

  set primaryIndex(int value) {
    _primaryIndex.value = value;
  }

  final _currentSecondaryIndex = 0.obs;
  int get currentSecondaryIndex => _currentSecondaryIndex.value;
  late TabController secondaryTabController= TabController(length: 4, vsync: this);
  final _secondaryIndex = 0.obs;

  int get secondaryIndex => _secondaryIndex.value;

  set secondaryIndex(int value) {
    _secondaryIndex.value = value;
  }

  RxList<TrackItem> tracks = <TrackItem>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasNext = false.obs;
  final errorMessage = RxnString();
  final loadMoreError = RxnString();
  int _page = 1;
  final int _limit = 10;
  final topTracksScrollController = ScrollController();
  @override
/* <<<<<<<<<<<<<<  ✨ Windsurf Command ⭐ >>>>>>>>>>>>>>>> */
  Future<void> onInit() async {
    super.onInit();
    userName.value = await UserPrivateRepo().getUsername() ?? '';
    primaryTabController = TabController(length: 3, vsync: this);
    primaryTabController.addListener(() {
      primaryIndex = primaryTabController.index;
    });

    secondaryTabController.addListener(() {
      secondaryIndex = secondaryTabController.index;
    });
    await getTracksFirstPage();
    topTracksScrollController.addListener(() {
      if (topTracksScrollController.position.pixels >=
          topTracksScrollController.position.maxScrollExtent - 100) {
         getTracksNextPage();
      }
    });
  }

  @override
  void onClose() {
    primaryTabController.dispose();
    secondaryTabController.dispose();
    super.onClose();
  }

  void onPrimaryTabClick(int id) {
    primaryIndex = id;
  }

  void onSecondaryTabClick(int id) {
    primaryIndex = id;
  }

  final List<Widget> page = [
    const HomeScreen(),
    const ExplorePage(),
    const LibraryPage(),
  ];

  void onPageChanged(int index) {
    _currentPrimaryIndex.value = index;
  }

  void goToStatsScreen() {
    Get.toNamed<dynamic>(AppRoutes.stats_screen);
  }

  Future<void> goToSong({Track? track}) async {
    final PlaylistController playlistController = Get.find()
    ..selectedSong = track;
    await Get.toNamed<dynamic>(AppRoutes.song_screen);
  }

  void goToSettingsScreen() {
    Get.toNamed<dynamic>(AppRoutes.settings_screen);
  }

  Future<void> getTracksFirstPage() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      _page = 1;
      final response = await _repository.getTracks({
        // 'search': searchController.text,
        'limit': _limit,
        'page': _page,
      });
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

  Future<void> getTracksNextPage() async {
    if (!hasNext.value || isLoadingMore.value) return;
    isLoadingMore.value = true;
    loadMoreError.value = null;
    try {
      _page += 1;
      final pageData = await _repository.getTracks(
          {
            'limit': _limit,
            'page': _page,
          });
      tracks.addAll(pageData?.data?.tracks ?? []);
      hasNext.value = pageData?.data?.pagination?.has_next ?? false;
    } catch (e) {
      _page -= 1;
      loadMoreError.value = e.toString();
    } finally {
      isLoadingMore.value = false;
    }
  }
}