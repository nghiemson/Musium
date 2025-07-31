import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class SettingsController extends GetxController {
  RxBool isDarkMode = false.obs;
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  RxBool oldPwObscureText = true.obs;
  RxBool newPwObscureText = true.obs;
  RxBool confirmObscureText = true.obs;

  void changeOldPwObscureText() {
    oldPwObscureText.value = !oldPwObscureText.value;
  }

  void changeNewPwObscureText() {
    newPwObscureText.value = !newPwObscureText.value;
  }

  void changeConfirmObscureText() {
    confirmObscureText.value = !confirmObscureText.value;
  }

  void goToProfile() {
    Get.toNamed<dynamic>(AppRoutes.profile_screen);
  }

  void goToChangePassword() {
    Get.toNamed<dynamic>(AppRoutes.change_password_screen);
  }

  void goToEditProfile() {
    Get.toNamed<dynamic>(AppRoutes.edit_profile_screen);
  }
}