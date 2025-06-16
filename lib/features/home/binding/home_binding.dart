import 'package:get/get.dart';
import 'package:musium/features/home/controller/home_controller.dart';

class HomeBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(HomeController.new, fenix: true),
    ];
  }

}