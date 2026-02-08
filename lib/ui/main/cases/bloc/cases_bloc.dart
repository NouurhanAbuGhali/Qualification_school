import 'dart:core';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muli_project_managmenet/core/resource/data.dart';
import 'package:muli_project_managmenet/ui/main/cases/model/cases_model.dart';

abstract class CasesState {}

class CasesInitial extends CasesState {}

class CasesProgress extends CasesState {}

class CasesSuccess extends CasesState {
  final List<CasesModel> Cases;
  CasesSuccess({required this.Cases});
}

class CasesFailure extends CasesState {}

class CasesCubit extends Cubit<CasesState> {
  CasesCubit() : super(CasesInitial());

  void getCasesData() async {
    emit(CasesProgress());

    print("${students.length}...............................");
    List<CasesModel> Cases = await importExcelFileForCases();
    print("${Cases[0].numberOfCases}...............................");
    print("${Cases[0].casesName}...............................");

    emit(CasesSuccess(Cases: Cases));
  }
}
