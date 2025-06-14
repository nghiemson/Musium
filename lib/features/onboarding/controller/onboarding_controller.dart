import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {

  Rx<int> currentIndex = 0.obs;

  final pageController = PageController();

  void updatePageIndicator(int index) => currentIndex.value = index;

}