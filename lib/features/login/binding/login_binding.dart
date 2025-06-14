import 'package:get/get.dart';
import 'package:musium/features/login/controller/login_controller.dart';

class LoginBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(LoginController.new, fenix: true),
    ];
  }
}