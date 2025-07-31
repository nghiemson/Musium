import 'package:get/get.dart';
import 'package:musium/features/settings/controller/settings_controller.dart';

class SettingsBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(SettingsController.new, fenix: true),
    ];
  }
}