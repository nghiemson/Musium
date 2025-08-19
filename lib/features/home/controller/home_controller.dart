import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/explore/view/explore_page.dart';
import 'package:musium/features/home/view/home_screen.dart';
import 'package:musium/features/library/view/library_page.dart';
import 'package:musium/features/login/repository/user_private_repository.dart';

class HomeController extends GetxController with GetTickerProviderStateMixin {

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

  @override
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

  void goToSettingsScreen() {
    Get.toNamed<dynamic>(AppRoutes.settings_screen);
  }
}