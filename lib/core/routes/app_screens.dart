import 'package:get/get.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/explore/binding/explore_binding.dart';
import 'package:musium/features/explore/view/explore_page.dart';
import 'package:musium/features/home/binding/home_binding.dart';
import 'package:musium/features/home/view/home_page.dart';
import 'package:musium/features/home/view/home_screen.dart';
import 'package:musium/features/home/view/stats_screen.dart';
import 'package:musium/features/library/binding/library_binding.dart';
import 'package:musium/features/library/view/artist_screen.dart';
import 'package:musium/features/library/view/library_page.dart';
import 'package:musium/features/library/view/search_screen.dart';
import 'package:musium/features/library/view/your_liked_screen.dart';
import 'package:musium/features/login/binding/login_binding.dart';
import 'package:musium/features/login/view/login_password_screen.dart';
import 'package:musium/features/login/view/signup_screen.dart';
import 'package:musium/features/onboarding/binding/onboarding_binding.dart';
import 'package:musium/features/onboarding/view/onboarding_screen.dart';
import 'package:musium/features/playlist/binding/playlist_binding.dart';
import 'package:musium/features/playlist/view/add_to_playlist_screen.dart';
import 'package:musium/features/playlist/view/create_new_playlist_screen.dart';
import 'package:musium/features/playlist/view/menu_screen.dart';
import 'package:musium/features/playlist/view/playlist_screen.dart';
import 'package:musium/features/playlist/view/queue_screen.dart';
import 'package:musium/features/playlist/view/sleep_timer_screen.dart';
import 'package:musium/features/playlist/view/song_screen.dart';
import 'package:musium/features/settings/binding/settings_binding.dart';
import 'package:musium/features/settings/view/change_password_screen.dart';
import 'package:musium/features/settings/view/edit_profile_screen.dart';
import 'package:musium/features/settings/view/profile_screen.dart';
import 'package:musium/features/settings/view/settings_screen.dart';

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
      name: AppRoutes.stats_screen,
      page: StatsScreen.new,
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
      name: AppRoutes.your_liked_screen,
      page: YourLikedScreen.new,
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
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.menu_screen,
      page: MenuScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.sleep_timer_screen,
      page: SleepTimerScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.add_to_playlist_screen,
      page: AddToPlaylistScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.queue_screen,
      page: QueueScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.create_new_playlist_screen,
      page: CreateNewPlaylistScreen.new,
      binding: PlaylistBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.artist_screen,
      page: ArtistScreen.new,
      binding: LibraryBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.settings_screen,
      page: SettingsScreen.new,
      binding: SettingsBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.change_password_screen,
      page: ChangePasswordScreen.new,
      binding: SettingsBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.profile_screen,
      page: ProfileScreen.new,
      binding: SettingsBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.edit_profile_screen,
      page: EditProfileScreen.new,
      binding: SettingsBinding(),
    ),
  ];
}
