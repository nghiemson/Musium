import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';

class LoginController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  RxBool rememberMe = true.obs;
  RxBool obscureText = true.obs;
  RxBool confirmObscureText = true.obs;

  void changeRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void changeObscureText() {
    obscureText.value = !obscureText.value;
  }

  void changeConfirmObscureText() {
    confirmObscureText.value = !confirmObscureText.value;
  }

  Future<void> login() async {
    await Get.toNamed(AppRoutes.home_page);
  }
  Future<void> signUp() async {}
  }