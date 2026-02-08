import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/config/localization/setting_keys.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text_field.dart';
import 'package:muli_project_managmenet/ui/splash/controller/splash2_controller.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class Splashscreen2 extends StatelessWidget {
  Splashscreen2({super.key});

  final SplashController2 Spla = Get.put(SplashController2());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: const SizedBox(),
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: const SizedBox(),
            ),
          ),
          Obx(() {
            return AnimatedPositioned(
              duration: Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              left: MediaQuery.of(context).size.width * .05,
              right: MediaQuery.of(context).size.width * .05,
              top:
                  MediaQuery.of(context).size.height * .3 -
                  (Spla.isChanePlace.value ? 160 : 0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 1200),
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value,
                          child: Container(
                            padding: EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black,
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Hero(
                              tag: "icon",
                              child: Icon(
                                Icons.handshake_outlined,
                                size: 48,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 32),
                    ///////////////////////
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 1200),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - value)),
                            child: Column(
                              children: [
                                Text(
                                  AppStrings.splashRehabilitation.tr,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w300,
                                    //  letterSpacing: 8,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Container(
                                  width: 350,
                                  child: Text(
                                    AppStrings.splashDisabled.tr,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      // letterSpacing: 4,
                                    ),
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 3,
                                    softWrap: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
          Positioned(
            left: MediaQuery.of(context).size.width * .10,
            right: MediaQuery.of(context).size.width * .10,
            top: MediaQuery.of(context).size.height * .42,
            child: Obx(() {
              return AnimatedScale(
                curve: Cubic(0.58, -0.3, 0.32, 1),
                duration: Duration(milliseconds: 800),
                scale: Spla.isChanePlace.value ? 1 : 0,
                child: Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black12.withValues(alpha: 0.6)),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 20,
                            left: 8.0,
                            right: 8.0,
                            bottom: 16.0,
                          ),
                          child: CustomTextField(
                            label: "اسم المستخدم",
                            prefixIconData: Icons.person_outline,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 6.0,
                          ),
                          child: CustomTextField(
                            label: "كلمة المرور ",
                            prefixIconData: Icons.lock_outline,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(right: 18.0, top: 8.0),
                          alignment: Alignment.centerRight,
                          child: Text(
                            "نسيت كلمة المرور",
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ElevatedButton(
                            onPressed: () {
                              Spla.goToMainScreen();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade200,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "تسجيل الدخول ",
                              style: AppTextStyle.withColor(
                                AppTextStyle.buttonMedium,
                                Colors.red,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
