import 'package:get/get.dart';
import 'package:musium/features/explore/controller/explore_controller.dart';
import 'package:musium/features/home/controller/home_controller.dart';
import 'package:musium/features/library/controller/library_controller.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';

class HomeBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(HomeController.new, fenix: true),
      Bind.lazyPut(ExploreController.new),
      Bind.lazyPut(LibraryController.new),
      Bind.lazyPut(PlaylistController.new)
    ];
  }
}