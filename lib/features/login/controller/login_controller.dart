import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  RxBool rememberMe = true.obs;
  RxBool obscureText = true.obs;

  void changeRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void changeObscureText() {
    obscureText.value = !obscureText.value;
  }

  Future<void> login() async {}
}