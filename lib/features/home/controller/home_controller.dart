import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/features/explore/view/explore_page.dart';
import 'package:musium/features/home/view/home_screen.dart';

class HomeController extends GetxController {

  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  ScrollController scrollController = ScrollController();

  final List<Widget> page = [
    HomeScreen(),ExplorePage(),SizedBox(),
  ];

  void onPageChanged(int index) {
    _currentIndex.value = index;
  }
}