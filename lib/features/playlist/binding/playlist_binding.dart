import 'package:get/get.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';

class PlaylistBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(PlaylistController.new, fenix: true),
    ];
  }
}