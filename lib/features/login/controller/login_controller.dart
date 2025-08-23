import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/login/repository/login_repository.dart';
import 'package:musium/features/login/repository/user_private_repository.dart';

class LoginController extends GetxController {
  LoginController(this._repository);

  final ILoginRepository _repository;
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  RxBool rememberMe = true.obs;
  RxBool obscureText = true.obs;
  RxBool confirmObscureText = true.obs;
  UserPrivateRepo _ = UserPrivateRepo();

  @override
  void onInit() {
    super.onInit();
    usernameController.text = 'test1';
    passwordController.text = 'Password123';
  }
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
    await EasyLoading.show();
    final res = await _repository.login(
        username: usernameController.text, password: passwordController.text);
    if (res != null) {
      await _.saveUsername(res.data?.username ?? '');
      await EasyLoading.dismiss();
      await Get.offAndToNamed<dynamic>(AppRoutes.home_page);
    }
  }

  Future<void> signUp() async {
    await EasyLoading.show();
    final res = await _repository.signup(
        username: usernameController.text,
        password: passwordController.text,
        email: emailController.text);
    await EasyLoading.dismiss();
    if (res == true) {
      await Get.offAndToNamed<dynamic>(AppRoutes.login_screen);
    }
  }
}
