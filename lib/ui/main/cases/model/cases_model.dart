import 'package:muli_project_managmenet/core/enums/custom_enum.dart';

class CasesModel {
  final String casesId;
  final Cases casesName;
  final int numberOfCases;

  CasesModel({
    required this.casesName,
    required this.numberOfCases,
    required this.casesId,
  });
}
