import 'dart:core';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muli_project_managmenet/core/resource/data.dart';
import 'package:muli_project_managmenet/ui/main/classes/model/classes_model.dart';

abstract class ClassesState {}

class ClassesInitial extends ClassesState {}

class ClassesProgress extends ClassesState {}

class ClassesSuccess extends ClassesState {
  final List<ClassesModel> Classes;
  ClassesSuccess({required this.Classes});
}

class ClassesFailure extends ClassesState {}

class ClassesCubit extends Cubit<ClassesState> {
  ClassesCubit() : super(ClassesInitial());

  void getClassesData() async {
    emit(ClassesProgress());

    List<ClassesModel> classes = await importExcelFileForClasses();

    emit(ClassesSuccess(Classes: classes));
  }
}
