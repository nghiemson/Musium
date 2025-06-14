import 'package:get/get.dart';
import 'package:musium/features/onboarding/controller/onboarding_controller.dart';

class OnboardingBinding extends Binding {
  @override
  List<Bind<dynamic>> dependencies() {
    return [
      Bind.lazyPut(OnboardingController.new, fenix: true),
    ];
  }
}