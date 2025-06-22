import 'package:get/get.dart';
import 'package:musium/features/explore/controller/explore_controller.dart';

class ExploreBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(ExploreController.new, fenix: true),
    ];
  }
}