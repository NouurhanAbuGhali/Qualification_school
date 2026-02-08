import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/splash/controller/splash_controller.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SizedBox(
        height: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Center(
              child: Obx(() {
                return AnimatedScale(
                  curve: Cubic(0.58, -0.3, 0.32, 1),
                  duration: Duration(milliseconds: 600),
                  scale: controller.isDotScale.value ? 12 : 1,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: controller.isDotScale.value
                        ? null
                        : Center(
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: Theme.of(
                                context,
                              ).scaffoldBackgroundColor,
                            ),
                          ),
                  ),
                );
              }),
            ),
            Obx(() {
              return AnimatedPositioned(
                duration: Duration(milliseconds: 500),
                curve: Cubic(0.68, -1.2, 0.265, 1),
                left:
                    (MediaQuery.of(context).size.width / 2) -
                    12 -
                    (controller.isDotCenter.value ? 0 : 80),
                child: CircleAvatar(radius: 12, backgroundColor: Colors.white),
              );
            }),

            Obx(() {
              return controller.isDotScale.value
                  ? SizedBox()
                  : Positioned(
                      bottom: 70,
                      child: ElevatedButton(
                        onPressed: () {
                          controller.changeDot(context);
                        },
                        child: Text(
                          "Set center",
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodySmall,
                            Theme.of(context).scaffoldBackgroundColor,
                          ),
                        ),
                      ),
                    );
            }),
          ],
        ),
      ),
    );
  }
}
