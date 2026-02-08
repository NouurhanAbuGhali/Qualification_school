import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/splash/controller/splash2_controller.dart';
import 'package:muli_project_managmenet/ui/splash/controller/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
    Get.put<SplashController2>(SplashController2());
  }
}
