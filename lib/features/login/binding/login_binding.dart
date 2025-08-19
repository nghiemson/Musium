import 'package:get/get.dart';
import 'package:musium/features/login/controller/login_controller.dart';
import 'package:musium/features/login/repository/login_repository.dart';

class LoginBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(() =>LoginController(Get.find()), fenix: true),
      Bind.lazyPut<ILoginRepository>(() => LoginRepository(Get.find())),

    ];
  }
}