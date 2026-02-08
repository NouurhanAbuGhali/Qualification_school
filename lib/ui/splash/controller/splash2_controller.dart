import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';

class SplashController2 extends GetxController {
  RxBool isChanePlace = false.obs;
  @override
  void onInit() async {
    await 5.delay(() {
      isChanePlace.value = false;
      print("kkkkkkkkkkkkkkkkkkkkkkkkk");
    });
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() async {
    await 5.delay(() {
      isChanePlace.value = true;
    });
    // TODO: implement onReady
    super.onReady();
  }

  void goToMainScreen() {
    Get.offNamed(Routes.mainScreen);
  }
}
