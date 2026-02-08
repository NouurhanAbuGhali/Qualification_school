import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/core/sharedPrefence/sharedPreference.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/splash/screen/splashSreen2.dart';

class SplashController extends GetxController {
  RxBool isDotCenter = false.obs;
  RxBool isDotScale = false.obs;
  final RxBool _isFirstTime = true.obs;
  final RxBool _isLoggedIn = true.obs;
  bool get isFirstTerm => _isFirstTime.value;

  bool get isLoggedIn => _isLoggedIn.value;

  @override
  void onInit() {
    super.onInit();
  }

  void _loadedInitialState() {
    _isFirstTime.value = MySharedPreference.getIsFirst() ?? true;
    if (_isFirstTime.value) {
      //5.delay(() {
      Get.offAndToNamed(Routes.mainScreen);
      // });
    }
    _isLoggedIn.value = MySharedPreference.getIsLogIn() ?? false;
    if (_isLoggedIn.value) {
      5.delay(() {
        Get.offAndToNamed(Routes.mainScreen);
      });
    }
  }

  void setFirstTimeOnce() {
    _isFirstTime.value = false;
    MySharedPreference.setIsFirst(false);
  }

  void login() {
    _isLoggedIn.value = true;
    MySharedPreference.setIsLogin(true);
  }

  void changeDot(BuildContext context) async {
    isDotCenter.value = !isDotCenter.value;
    //update(["isDotCenter"]);

    await Future.delayed(Duration(milliseconds: 520), () async {
      //update(["isDotScale"]);

      isDotScale.value = !isDotScale.value;
      await Future.delayed(Duration(milliseconds: 450), () {
        //update(["isDotScale"]);
      });
      goToSplashScreen(context);
    });
  }

  void goToSplashScreen(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondreyAnimation) {
          return Splashscreen2();
        },
        transitionsBuilder: (context, animation, secondreyAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
            child: child,
          );
        },
      ),
    );
    //  _loadedInitialState();
  }

  // void logout() {
  //   _isLoggedIn.value = false;
  //   _storge.write("isLoggedIn", false);
  // }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}
