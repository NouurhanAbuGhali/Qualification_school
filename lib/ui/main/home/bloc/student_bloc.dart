import 'dart:core';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muli_project_managmenet/core/resource/data.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';

abstract class StudentState {}

class StudentInitial extends StudentState {}

class StudentProgress extends StudentState {}

class StudentSuccess extends StudentState {
  final List<StudentModel> student;
  StudentSuccess({required this.student});
}

class StudentFailure extends StudentState {}

class StudentCubit extends Cubit<StudentState> {
  StudentCubit() : super(StudentInitial());

  void getStudentData() async {
    emit(StudentProgress());
    List<StudentModel>? students;
    students = await importExcelFileForStudent();
    emit(StudentSuccess(student: students));
  }
}
