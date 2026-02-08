import 'package:muli_project_managmenet/core/enums/custom_enum.dart';
import 'package:muli_project_managmenet/ui/main/cases/model/cases_model.dart';

class ClassesModel {
  final String classesId;
  final Classes classesName;
  final int numberOfStudent;
  final CasesModel deafCases;
  final CasesModel mentalCases;

  ClassesModel({
    required this.mentalCases,
    required this.deafCases,
    required this.classesId,
    required this.classesName,
    required this.numberOfStudent,
  });
}
