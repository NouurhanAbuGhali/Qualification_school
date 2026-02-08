import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/bloc/student_bloc.dart';

class MainScreenController extends GetxController {
  GlobalKey<ScaffoldState> mainKey = GlobalKey();

  @override
  void onInit() {
    getStudentData();
    print("kfjdjkngdfjknfkjhkghdfkhgdfsiasdlj");
    super.onInit();
  }

  getStudentData() {
    (Get.context)!.read<StudentCubit>().getStudentData();
  }
}
