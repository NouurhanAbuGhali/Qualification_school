import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/classes/bloc/classes_bloc.dart';

class ClassesController extends GetxController {
  GlobalKey<ScaffoldState> mainKey = GlobalKey();
  @override
  void onInit() {
    (Get.context)!.read<ClassesCubit>().getClassesData();
    super.onInit();
  }
}
