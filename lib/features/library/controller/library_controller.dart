import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/library/repository/library_repository.dart';
import 'package:musium/features/playlist/entity/playlist_model.dart';

class LibraryController extends GetxController {

  LibraryRepository _repository = LibraryRepository(Get.find());
  TextEditingController searchController = TextEditingController();
  RxList<PlaylistModel> playlists = <PlaylistModel>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasNext = false.obs;
  final errorMessage = RxnString();
  final loadMoreError = RxnString();
  int _page = 1;
  final int _limit = 10;

  Timer? _debounce;

  var currentIndex = 0.obs;
  var isFollowed = false.obs;
  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        fetchNextPage();
      }
    });
    // if (searchController.text.isNotEmpty) {
    //   fetchFirstPage();
    // }
    fetchFirstPage();
  }

  void onSelected(int index) {
    currentIndex.value = index;
  }

  void onFollowed() {
    isFollowed.value = !isFollowed.value;
  }

  Future<void> goToPlayList({PlaylistModel? playlist}) async {
    await Get.toNamed<dynamic>(AppRoutes.playlist_screen, arguments: playlist);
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

  Future<void> fetchFirstPage() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      _page = 1;
      final pageData = await _repository.getPlaylist({
        // 'search': searchController.text,
        'limit': _limit,
        'page': _page,
      });
      playlists.assignAll(pageData?.data?.playlists?.toList() ?? []);
      hasNext.value = pageData?.data?.pagination?.has_next ?? false;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void onEndReached() {
    if (!hasNext.value || isLoadingMore.value) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), fetchNextPage);
  }

  Future<void> fetchNextPage() async {
    if (!hasNext.value || isLoadingMore.value) return;
    isLoadingMore.value = true;
    loadMoreError.value = null;
    try {
      _page += 1;
      final pageData = await _repository.getPlaylist(
          {
            'limit': _limit,
            'page': _page,
          });
      playlists.addAll(pageData?.data?.playlists ?? []);
      hasNext.value = pageData?.data?.pagination?.has_next ?? false;
    } catch (e) {
      _page -= 1;
      loadMoreError.value = e.toString();
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> refreshAll() => fetchFirstPage();
}