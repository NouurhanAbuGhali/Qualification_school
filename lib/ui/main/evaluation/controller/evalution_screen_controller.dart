import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/bloc/evalution_bloc.dart';

class EvaluationScreenController extends GetxController {
  GlobalKey<ScaffoldState> mainKey = GlobalKey();

  @override
  void onInit() {
    getEvaluationData();
    super.onInit();
  }

  getEvaluationData() {
    (Get.context)!.read<EvalutionCubit>().getEvalutionData();
  }
}
