import 'dart:core';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muli_project_managmenet/core/getStorage/get_storage.dart';
import 'package:muli_project_managmenet/core/resource/data.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';

abstract class EvaluationState {}

class EvaluationInitial extends EvaluationState {}

class EvaluationProgress extends EvaluationState {}

class EvalutionSuccess extends EvaluationState {
  final List<StudentModel> studentsHaveEvaluation;
  final List<TeacherModel> teachersHaveEvaluation;
  EvalutionSuccess({
    required this.studentsHaveEvaluation,
    required this.teachersHaveEvaluation,
  });
}

class EvalutionFailure extends EvaluationState {}

class EvalutionCubit extends Cubit<EvaluationState> {
  EvalutionCubit() : super(EvaluationInitial());

  void getEvalutionData() async {
    emit(EvaluationProgress());
    List<StudentModel> studentsHaveEvaluation = [];
    List<TeacherModel> teachersHaveEvaluation = [];

    Map<String, dynamic>? data;

    data = await MyGetStorage.getStorageStudentEvaluation();
    for (var student in students) {
      if (data != null) {
        if (data.keys.contains(student.guradianId)) {
          studentsHaveEvaluation.add(student);
        }
      }
    }
    data = await MyGetStorage.getStorageTeacherEvaluation();

    for (var teacher in teachers) {
      if (data != null) {
        if (data.keys.contains(teacher.teacherId)) {
          teachersHaveEvaluation.add(teacher);
        }
      }
    }
    emit(
      EvalutionSuccess(
        studentsHaveEvaluation: studentsHaveEvaluation,
        teachersHaveEvaluation: teachersHaveEvaluation,
      ),
    );
  }
}
