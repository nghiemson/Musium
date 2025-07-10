import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/explore/binding/explore_binding.dart';
import 'package:musium/features/explore/view/explore_page.dart';
import 'package:musium/features/home/binding/home_binding.dart';
import 'package:musium/features/home/view/home_page.dart';
import 'package:musium/features/home/view/home_screen.dart';
import 'package:musium/features/library/binding/library_binding.dart';
import 'package:musium/features/library/view/library_page.dart';
import 'package:musium/features/library/view/search_screen.dart';
import 'package:musium/features/login/binding/login_binding.dart';
import 'package:musium/features/login/view/login_password_screen.dart';
import 'package:musium/features/login/view/signup_screen.dart';
import 'package:musium/features/onboarding/binding/onboarding_binding.dart';
import 'package:musium/features/onboarding/view/onboarding_screen.dart';
import 'package:musium/features/playlist/binding/playlist_binding.dart';
import 'package:musium/features/playlist/view/playlist_screen.dart';
import 'package:musium/features/song/binding/song_binding.dart';
import 'package:musium/features/song/view/menu_screen.dart';
import 'package:musium/features/song/view/sleep_timer_screen.dart';
import 'package:musium/features/song/view/song_screen.dart';

class AppScreens {
  AppScreens._();

  static final pages = [
    GetPage<dynamic>(
      name: AppRoutes.login_screen,
      page: LoginWithPasswordScreen.new,
      binding: LoginBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.signup_screen,
      page: SignUpScreen.new,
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
    GetPage<dynamic>(
      name: AppRoutes.explore_page,
      page: ExplorePage.new,
      binding: ExploreBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.home_screen,
      page: HomeScreen.new,
      binding: HomeBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.library_page,
      page: LibraryPage.new,
      binding: LibraryBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.search_screen,
      page: SearchScreen.new,
      binding: LibraryBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.playlist_screen,
      page: PlaylistScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.song_screen,
      page: SongScreen.new,
      binding: SongBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.menu_screen,
      page: MenuScreen.new,
      binding: SongBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.sleep_timer_screen,
      page: SleepTimerScreen.new,
      binding: SongBinding(),
    ),
  ];
}
