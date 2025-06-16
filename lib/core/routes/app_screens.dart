import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/home/binding/home_binding.dart';
import 'package:musium/features/home/view/home_page.dart';
import 'package:musium/features/login/binding/login_binding.dart';
import 'package:musium/features/login/view/login_password_screen.dart';
import 'package:musium/features/login/view/login_sns_screen.dart';
import 'package:musium/features/onboarding/binding/onboarding_binding.dart';
import 'package:musium/features/onboarding/view/onboarding_screen.dart';

class AppScreens {
  AppScreens._();

  static final pages = [
    GetPage<dynamic>(
      name: AppRoutes.login_sns_screen,
      page: LoginWithSNSScreen.new,
      binding: LoginBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.login_password_screen,
      page: LoginWithPasswordScreen.new,
      binding: LoginBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.onboarding_screen,
      page: OnboardingScreen.new,
      binding: OnboardingBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.home_page,
      page: HomePage.new,
      binding: HomeBinding(),
    ),
  ];
}
