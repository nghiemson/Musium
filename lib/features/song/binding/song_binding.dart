import 'package:get/get.dart';
import 'package:musium/features/song/controller/song_controller.dart';

class SongBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(SongController.new, fenix: true),
    ];
  }
}