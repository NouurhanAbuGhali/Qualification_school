import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/core/getStorage/get_storage.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';

class TeacherDetailsController extends GetxController {
  final TeacherModel teacherModel = Get.arguments;
  Map<String, dynamic>? data;

  late RxString externalParticipation;
  late RxString jobDuties;
  late RxString additionalTasks;
  late RxString comments;
  final TextEditingController externalParticipationController =
      TextEditingController();
  final TextEditingController jobDutiesController = TextEditingController();
  final TextEditingController additionalTasksController =
      TextEditingController();
  final TextEditingController commentsController = TextEditingController();

  Map<String, dynamic>? teacherEvaluation = {};

  @override
  void onInit() async {
    checkTeacherEvaluation();
    super.onInit();
  }

  void checkTeacherEvaluation() async {
    data = await MyGetStorage.getStorageTeacherEvaluation();
    if (data != null) {
      if (data!.containsKey(teacherModel.teacherId)) {
        List studentData = data![teacherModel.teacherId] ?? [];
        externalParticipation = convertFromStringToRxString(studentData[0]);
        jobDuties = convertFromStringToRxString(studentData[1]);
        additionalTasks = convertFromStringToRxString(studentData[2]);
        comments = convertFromStringToRxString(studentData[3]);
      } else {
        externalParticipation = "".obs;
        jobDuties = "".obs;
        additionalTasks = "".obs;
        comments = "".obs;
      }
    } else {
      externalParticipation = "".obs;
      jobDuties = "".obs;
      additionalTasks = "".obs;
      comments = "".obs;
    }
  }

  Future<void> saveTeacherEvaluation() async {
    if (data != null) {
      teacherEvaluation = data;
      if (data!.containsKey(teacherModel.teacherId)) {
        teacherEvaluation!.update(teacherModel.teacherId, (newValue) {
          newValue = [
            externalParticipation.value,
            jobDuties.value,
            additionalTasks.value,
            comments.value,
          ];
          return newValue;
        });
      } else {
        teacherEvaluation!.addAll({
          teacherModel.teacherId: [
            externalParticipation.value,
            jobDuties.value,
            additionalTasks.value,
            comments.value,
          ],
        });
      }
    } else {
      teacherEvaluation![teacherModel.teacherId] = [
        externalParticipation.value,
        jobDuties.value,
        additionalTasks.value,
        comments.value,
      ];

      teacherEvaluation!.addAll({
        teacherModel.teacherId: [
          externalParticipation.value,
          jobDuties.value,
          additionalTasks.value,
          comments.value,
        ],
      });
    }

    MyGetStorage.saveStorageTeacherEvaluation(teacherEvaluation!);
  }

  RxString convertFromStringToRxString(String state) {
    return state.obs;
  }
}
