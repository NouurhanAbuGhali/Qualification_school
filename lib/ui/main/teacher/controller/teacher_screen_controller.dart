import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/teacher/bloc/teacher_bloc.dart';

class TeacherScreenController extends GetxController {
  GlobalKey<ScaffoldState> mainKey = GlobalKey();

  @override
  void onInit() {
    getTeacherData();
    super.onInit();
  }

  getTeacherData() {
    (Get.context)!.read<TeacherCubit>().getTeacherData();
  }
}
