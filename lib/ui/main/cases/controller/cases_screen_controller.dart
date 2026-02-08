import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/cases/bloc/cases_bloc.dart';

class CasesScreenController extends GetxController {
  GlobalKey<ScaffoldState> mainKey = GlobalKey();

  @override
  void onInit() {
    getCasesData();
    super.onInit();
  }

  getCasesData() {
    (Get.context)!.read<CasesCubit>().getCasesData();
  }
}
