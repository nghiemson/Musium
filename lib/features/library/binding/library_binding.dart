import 'package:get/get.dart';
import 'package:musium/features/library/controller/library_controller.dart';

class LibraryBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(LibraryController.new, fenix: true),
    ];
  }
}