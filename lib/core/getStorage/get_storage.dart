import 'package:get_storage/get_storage.dart';
import 'package:muli_project_managmenet/core/constant/constant.dart';

class MyGetStorage {
  MyGetStorage._();
  static late final _getStorage;

  static Future<void> init() async {
    await GetStorage.init();
    _getStorage = GetStorage();
  }

  static Future<void> saveStorageStudentEvaluation(
    Map<String, dynamic> studentEvaluation,
  ) async {
    await _getStorage.write(studentsEvaluation, studentEvaluation);
  }

  static Future<Map<String, dynamic>?> getStorageStudentEvaluation() async {
    Map<String, dynamic>? data;
    if (_getStorage.read(studentsEvaluation) != null) {
      data = await _getStorage.read(studentsEvaluation);
      return data;
    }
    return null;
  }

  static Future<void> saveStorageTeacherEvaluation(
    Map<String, dynamic> teacherEvaluation,
  ) async {
    await _getStorage.write(teacherEvaluations, teacherEvaluation);
  }

  static Future<Map<String, dynamic>?> getStorageTeacherEvaluation() async {
    Map<String, dynamic>? data;
    if (_getStorage.read(teacherEvaluations) != null) {
      data = await _getStorage.read(teacherEvaluations);
      return data;
    }
    return null;
  }
}
