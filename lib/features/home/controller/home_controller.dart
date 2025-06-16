import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;

  final List<Widget> page = [
    SizedBox(),SizedBox(),SizedBox(),
  ];

  void onPageChanged(int index) {
    _currentIndex.value = index;
  }
}