import 'package:bloc/bloc.dart';
import 'package:muli_project_managmenet/core/resource/data.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';

abstract class TeacherState {}

class TeacherInitial extends TeacherState {}

class TeacherProgress extends TeacherState {}

class TeacherSuccess extends TeacherState {
  final List<TeacherModel> teachers;
  TeacherSuccess({required this.teachers});
}

class TeacherFailure extends TeacherState {}

class TeacherCubit extends Cubit<TeacherState> {
  TeacherCubit() : super(TeacherInitial());

  void getTeacherData() async {
    emit(TeacherProgress());
    List<TeacherModel> teachers;
    teachers = await importExcelFileForTeacher();
    emit(TeacherSuccess(teachers: teachers));
  }
}
