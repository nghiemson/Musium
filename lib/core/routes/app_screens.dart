import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/login/view/login_screen.dart';

class AppScreens {
  AppScreens._();

  static final pages = [
    GetPage<dynamic>(
      name: AppRoutes.login_screen,
      page: LoginScreen.new,
    ),
    GetPage<dynamic>(
      name: AppRoutes.onboarding_screen,
      page: LoginScreen.new,
    ),
  ];
}
